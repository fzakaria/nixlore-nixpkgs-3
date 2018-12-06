From: "Wolfereign" <nvonwolff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitwarden-cli: init at v1.6.0
Date: Thu, 06 Dec 2018 21:05:27 +0000
Message-ID: <51637.patch.3a3a5e0c83fd@nixpkgs.nixlore.dev>
In-Reply-To: <51637@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637/commits/3a3a5e0c83fd63f25a859d8be1797febcd31ea9d
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 pkgs/tools/security/bitwarden-cli/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/security/bitwarden-cli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 87c144f0d42d..e60ebc1a7ad4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4718,6 +4718,11 @@
     github = "woffs";
     name = "Frank Doepper";
   };
+  wolfereign = {
+    email = "nvonwolff@gmail.com";
+    github = "Wolfereign";
+    name = "Wolfereign";
+  };
   womfoo = {
     email = "kranium@gikos.net";
     github = "womfoo";
diff --git a/pkgs/tools/security/bitwarden-cli/default.nix b/pkgs/tools/security/bitwarden-cli/default.nix
new file mode 100644
index 000000000000..64058c9439bf
--- /dev/null
+++ b/pkgs/tools/security/bitwarden-cli/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, nodejs }:
+
+stdenv.mkDerivation rec {
+  name = "bitwarden-cli-${version}";
+  version = "v1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "bitwarden";
+    repo = "cli";
+    rev = "${version}";
+    fetchSubmodules = true; 
+    sha256 = "1csdbv692l69lickzzl8246gvl0gi58hc91aja3xmb1kcxiphc7c";
+  };
+
+  buildInputs = [ nodejs ];
+  buildCommand = ''
+    unpackPhase  
+    cd "$sourceRoot"
+    export HOME="."
+
+    npm install
+    npm run dist:lin
+
+    mkdir -p "$out/bin"
+    cp "./dist/linux/bw" "$out/bin/bw"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Bitwarden Command-line Interface";
+    longDescription = ''
+      The Bitwarden CLI is a powerful, full-featured command-line interface (CLI) tool to access and manage a Bitwarden vault. The CLI is written with TypeScript and Node.js and can be run on Windows, macOS, and Linux distributions.
+    '';
+    homepage = "https://bitwarden.com/";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.wolfereign ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 333373f06057..6f5042d0d995 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -665,6 +665,8 @@ with pkgs;
 
   bcachefs-tools = callPackage ../tools/filesystems/bcachefs-tools { };
 
+  bitwarden-cli = callPackage ../tools/security/bitwarden-cli { };
+
   bmap-tools = callPackage ../tools/misc/bmap-tools { };
 
   bonnie = callPackage ../tools/filesystems/bonnie { };
