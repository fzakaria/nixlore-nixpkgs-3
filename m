From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] manual.configuration.userManagement: mkpasswd
Date: Fri, 30 Aug 2019 02:32:50 +0000
Message-ID: <67742.patch.9c72389ef0f0@nixpkgs.nixlore.dev>
In-Reply-To: <67742@nixpkgs.nixlore.dev>
References: <67742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67742/commits/9c72389ef0f0720b87ad8bd9894cad7e5dffdadc
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `nix run`.
---
 nixos/doc/manual/configuration/user-mgmt.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
index 00b955900a8d..faf8f06705a0 100644
--- a/nixos/doc/manual/configuration/user-mgmt.xml
+++ b/nixos/doc/manual/configuration/user-mgmt.xml
@@ -37,7 +37,7 @@
   groups, such as useradd, are no longer available. Passwords may still be
   assigned by setting the user's
   <link linkend="opt-users.users._name__.hashedPassword">hashedPassword</link>
-  option. A hashed password can be generated using <command>nix-shell --pure -p mkpasswd --run "mkpasswd -m sha-512"</command>
+  option. A hashed password can be generated using <command>nix run nixpkgs.mkpasswd -c mkpasswd -m sha-512</command>
  </para>
  <para>
   A user ID (uid) is assigned automatically. You can also specify a uid
