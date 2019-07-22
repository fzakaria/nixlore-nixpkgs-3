From: "Zephyr Spencer" <zyra@zyradyl.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-powerlevel10k init at 2019-07-28
Date: Mon, 22 Jul 2019 00:21:39 +0000
Message-ID: <65246.patch.3d31a41034b9@nixpkgs.nixlore.dev>
In-Reply-To: <65246@nixpkgs.nixlore.dev>
References: <65246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65246/commits/3d31a41034b95979d9247a417f4a4d4ef6d6844a
X-GitHub-Login: baka-yuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a fast, drop in replacement for zsh-powerlevel9k
---
 maintainers/maintainer-list.nix               |  9 ++++
 pkgs/shells/zsh/zsh-powerlevel10k/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/shells/zsh/zsh-powerlevel10k/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b98db4e61ad7..750226df82f8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5859,6 +5859,15 @@
     github = "zraexy";
     name = "David Mell";
   };
+  zyradyl = {
+    email = "zyra@zyradyl.moe";
+    github = "zyradyl";
+    keys = [{
+      longkeyid = "rsa4096/0x777457F87573F3ED";
+      fingerprint = "DDCE 7874 4833 D540 5E08 5E7A 7774 57F8 7573 F3ED";
+    }];
+    name = "Zephyr Spencer";
+  };
   zx2c4 = {
     email = "Jason@zx2c4.com";
     github = "zx2c4";
diff --git a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
new file mode 100644
index 000000000000..bbfa21e26a1f
--- /dev/null
+++ b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub }:
+
+# To make use of this derivation, use
+# `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`
+
+let
+  version = "2019-07-28";
+in
+
+stdenv.mkDerivation rec {
+  name = "powerlevel10k-${version}";
+
+  src = fetchFromGitHub {
+    owner = "romkatv";
+    repo = "powerlevel10k";
+    rev = "e3f5a1c3438b361d75080c3f06b95b4c98a66fee";
+    sha256 = "0nv3651xysngx8q2h795z7y16vrqajy3ybhnawc8kfzid06hs8zh";
+  };
+
+  installPhase= ''
+    install -D powerlevel10k.zsh-theme --target-directory=$out/share/zsh-powerlevel10k
+    install -D powerlevel9k.zsh-theme --target-directory=$out/share/zsh-powerlevel10k
+    install -D prompt_powerlevel10k_setup --target-directory=$out/share/zsh-powerlevel10k
+    install -D prompt_powerlevel9k_setup --target-directory=$out/share/zsh-powerlevel10k
+    install -D config/* --target-directory=$out/share/zsh-powerlevel10k/config
+    install -D functions/* --target-directory=$out/share/zsh-powerlevel10k/functions
+    install -D gitstatus/*.zsh --target-directory=$out/share/zsh-powerlevel10k/gitstatus
+    install -D gitstatus/bin/* --target-directory=$out/share/zsh-powerlevel10k/gitstatus/bin
+    install -D internal/* --target-directory=$out/share/zsh-powerlevel10k/internal
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A fast reimplementation of Powerlevel9k ZSH theme";
+    homepage = https://github.com/romkatv/powerlevel10k;
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [
+      maintainers.zyradyl
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf609b073b32..3058c3fe2efe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7026,6 +7026,8 @@ in
 
   zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };
 
+  zsh-powerlevel10k = callPackage ../shells/zsh/zsh-powerlevel10k { };
+
   zsh-command-time = callPackage ../shells/zsh/zsh-command-time { };
 
   zsh-you-should-use = callPackage ../shells/zsh/zsh-you-should-use { };
