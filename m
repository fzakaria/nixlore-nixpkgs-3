From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] calamares: set passwords with nixos-enter
Date: Tue, 29 Dec 2026 11:40:59 +0000
Message-ID: <608893.patch.8b9e6e0f78c8@nixpkgs.nixlore.dev>
In-Reply-To: <608893@nixpkgs.nixlore.dev>
References: <608893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608893/commits/8b9e6e0f78c806681a31db94c85223c262fb8e5d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With userborn, the users do not exist yet when the installer sets their
passwords. nixos-enter provides temporary ones.
---
 pkgs/by-name/ca/calamares/package.nix         |  6 ++-
 .../set-passwords-with-nixos-enter.patch      | 51 +++++++++++++++++++
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ca/calamares/set-passwords-with-nixos-enter.patch

diff --git a/pkgs/by-name/ca/calamares/package.nix b/pkgs/by-name/ca/calamares/package.nix
index dbe0f37c514c..a52b26be0bba 100644
--- a/pkgs/by-name/ca/calamares/package.nix
+++ b/pkgs/by-name/ca/calamares/package.nix
@@ -52,9 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     # FIXME: this really needs to be fixed on the module end
     ./dont-allow-manual-luks.patch
 
-    # Don't create users - they're already created by the installer
+    # Don't create users, NixOS creates them from the configuration
     # FIXME: upstream this?
     ./dont-create-users.patch
+
+    # NixOS might only create the users on the first boot, nixos-enter
+    # provides temporary ones until then
+    ./set-passwords-with-nixos-enter.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ca/calamares/set-passwords-with-nixos-enter.patch b/pkgs/by-name/ca/calamares/set-passwords-with-nixos-enter.patch
new file mode 100644
index 000000000000..584403f8598b
--- /dev/null
+++ b/pkgs/by-name/ca/calamares/set-passwords-with-nixos-enter.patch
@@ -0,0 +1,51 @@
+diff --git a/src/modules/users/SetPasswordJob.cpp b/src/modules/users/SetPasswordJob.cpp
+index ad1cebc..8e5b2eb 100644
+--- a/src/modules/users/SetPasswordJob.cpp
++++ b/src/modules/users/SetPasswordJob.cpp
+@@ -70,6 +70,18 @@ SetPasswordJob::make_salt( int length )
+ }
+ #endif
+ 
++/// Users might only be created on the first boot, nixos-enter provides temporary entries until then.
++static int
++setEncryptedPassword( const QDir& root, const QString& userName, const QString& encrypted )
++{
++    return Calamares::System::runCommand(
++               Calamares::System::RunLocation::RunInHost,
++               { "nixos-enter", "--root", root.absolutePath(), "--command", "chpasswd --encrypted" },
++               QString(),
++               userName + ':' + encrypted + '\n' )
++        .getExitCode();
++}
++
+ Calamares::JobResult
+ SetPasswordJob::exec()
+ {
+@@ -83,11 +95,11 @@ SetPasswordJob::exec()
+ 
+     if ( m_userName == "root" && m_newPassword.isEmpty() )  //special case for disabling root account
+     {
+-        int ec = Calamares::System::instance()->targetEnvCall( { "usermod", "-p", "!", m_userName } );
++        int ec = setEncryptedPassword( destDir, m_userName, "!" );
+         if ( ec )
+         {
+             return Calamares::JobResult::error( tr( "Cannot disable root account." ),
+-                                                tr( "usermod terminated with error code %1." ).arg( ec ) );
++                                                tr( "chpasswd terminated with error code %1." ).arg( ec ) );
+         }
+         return Calamares::JobResult::ok();
+     }
+@@ -101,11 +113,11 @@ SetPasswordJob::exec()
+ 
+     QString encrypted = QString::fromLatin1( crypt( m_newPassword.toUtf8(), salt.toUtf8() ) );
+ 
+-    int ec = Calamares::System::instance()->targetEnvCall( { "usermod", "-p", encrypted, m_userName } );
++    int ec = setEncryptedPassword( destDir, m_userName, encrypted );
+     if ( ec )
+     {
+         return Calamares::JobResult::error( tr( "Cannot set password for user %1." ).arg( m_userName ),
+-                                            tr( "usermod terminated with error code %1." ).arg( ec ) );
++                                            tr( "chpasswd terminated with error code %1." ).arg( ec ) );
+     }
+ 
+     return Calamares::JobResult::ok();
