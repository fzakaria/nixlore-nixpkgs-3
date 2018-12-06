From: "Wolfereign" <nvonwolff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix version string and trailing whitespace
Date: Thu, 06 Dec 2018 21:05:28 +0000
Message-ID: <51637.patch.c710cc398bc5@nixpkgs.nixlore.dev>
In-Reply-To: <51637@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637/commits/c710cc398bc5faa94182aed2c00780593b853c4f
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitwarden-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/bitwarden-cli/default.nix b/pkgs/tools/security/bitwarden-cli/default.nix
index 64058c9439bf..e731ebcff552 100644
--- a/pkgs/tools/security/bitwarden-cli/default.nix
+++ b/pkgs/tools/security/bitwarden-cli/default.nix
@@ -2,19 +2,19 @@
 
 stdenv.mkDerivation rec {
   name = "bitwarden-cli-${version}";
-  version = "v1.6.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "cli";
-    rev = "${version}";
+    rev = "v${version}";
     fetchSubmodules = true; 
     sha256 = "1csdbv692l69lickzzl8246gvl0gi58hc91aja3xmb1kcxiphc7c";
   };
 
   buildInputs = [ nodejs ];
   buildCommand = ''
-    unpackPhase  
+    unpackPhase
     cd "$sourceRoot"
     export HOME="."
 
