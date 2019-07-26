From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-powerlevel10k:init at 2019-07-23
Date: Fri, 26 Jul 2019 18:34:02 +0000
Message-ID: <65431.patch.3c0678bfb6c9@nixpkgs.nixlore.dev>
In-Reply-To: <65431@nixpkgs.nixlore.dev>
References: <65431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65431/commits/3c0678bfb6c9ee2557ed7c700e21e02743cb3352
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../shells/zsh/zsh-powerlevel10lk/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/shells/zsh/zsh-powerlevel10lk/default.nix

diff --git a/pkgs/shells/zsh/zsh-powerlevel10lk/default.nix b/pkgs/shells/zsh/zsh-powerlevel10lk/default.nix
new file mode 100644
index 000000000000..9f14fec011da
--- /dev/null
+++ b/pkgs/shells/zsh/zsh-powerlevel10lk/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub }:
+
+# To make use of this derivation, use
+# `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel9k/powerlevel9k.zsh-theme";`
+
+stdenv.mkDerivation rec {
+  pname = "powerlevel10k";
+  version = "2019-07-23";
+  src = fetchFromGitHub {
+    owner = "romkatv";
+    repo = "powerlevel10k";
+    rev = "5ef0ec415eefbc8b4431a6e4b8e2a5e0d299176a";
+    sha256 = "14fdvqgqswxkdam18c2pyvkf9889p5505a59mqdq3i9qcmv72ah0";
+  };
+
+  installPhase= ''
+    install -D powerlevel9k.zsh-theme --target-directory=$out/share/zsh-powerlevel9k
+    install -D functions/* --target-directory=$out/share/zsh-powerlevel9k/functions
+    install -D internal/* --target-directory=$out/share/zsh-powerlevel9k/internal
+  '';
+
+  meta = {
+    description = "A fast reimplementation of Powerlevel9k ZSH theme";
+    homepage = https://github.com/romkatv/powerlevel10k;
+    license = stdenv.lib.licenses.mit;
+
+    platforms = stdenv.lib.platforms.unix;
+    # maintainers = [ stdenv.lib.maintainers.pierrechevalier83 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af567069fa81..61a51ef8fac4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7040,6 +7040,8 @@ in
 
   zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };
 
+  zsh-powerlevel10k = callPackage ../shells/zsh/zsh-powerlevel10zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };zsh-powerlevel9k = callPackage ../shells/zsh/zsh-powerlevel9k { };k { };
+
   zsh-command-time = callPackage ../shells/zsh/zsh-command-time { };
 
   zsh-you-should-use = callPackage ../shells/zsh/zsh-you-should-use { };
