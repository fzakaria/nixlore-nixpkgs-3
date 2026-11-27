From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dconf2nix: add --maintainer to update script
Date: Fri, 27 Nov 2026 11:54:32 +0000
Message-ID: <594070.patch.449f4a6ec0ab@nixpkgs.nixlore.dev>
In-Reply-To: <594070@nixpkgs.nixlore.dev>
References: <594070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594070/commits/449f4a6ec0ab246f3158e867f8f7852013124506
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While adding the --maintainer line I've also fixed the update script
that broke when the repo moved to nix-community. Build is identical just
carries the update script generated version strings and maintainer lines
now.
---
 pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix | 5 +++--
 pkgs/development/tools/haskell/dconf2nix/update.sh     | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
index 0b3ff069c812..245dc85a7c93 100644
--- a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
+++ b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
@@ -15,7 +15,7 @@ mkDerivation {
   pname = "dconf2nix";
   version = "0.1.1";
   src = fetchgit {
-    url = "https://github.com/gvolpe/dconf2nix.git";
+    url = "https://github.com/nix-community/dconf2nix.git";
     sha256 = "0frqnq7ryr4gvkbb67n0615d9h1blps2kp55ic05n7wxyh26adgz";
     rev = "2fc3b0dfbbce9f1ea2ee89f3689a7cb95b33b63f";
     fetchSubmodules = true;
@@ -40,6 +40,7 @@ mkDerivation {
     text
   ];
   description = "Convert dconf files to Nix, as expected by Home Manager";
-  license = lib.licenses.asl20;
+  license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
   mainProgram = "dconf2nix";
+  maintainers = [ lib.maintainers.jtojnar ];
 }
diff --git a/pkgs/development/tools/haskell/dconf2nix/update.sh b/pkgs/development/tools/haskell/dconf2nix/update.sh
index 8129824e256b..bfe16c727672 100755
--- a/pkgs/development/tools/haskell/dconf2nix/update.sh
+++ b/pkgs/development/tools/haskell/dconf2nix/update.sh
@@ -16,11 +16,11 @@ dconf2nix_derivation_file="${script_dir}/dconf2nix.nix"
 old_version="$(sed -En 's/.*\bversion = "(.*?)".*/\1/p' "$dconf2nix_derivation_file")"
 
 # This is the latest release version of dconf2nix on GitHub.
-new_version=$(curl --silent "https://api.github.com/repos/gvolpe/dconf2nix/releases" | jq '.[0].tag_name' --raw-output)
+new_version=$(curl --silent "https://api.github.com/repos/nix-community/dconf2nix/releases" | jq '.[0].tag_name' --raw-output)
 
 echo "Updating dconf2nix from old version $old_version to new version $new_version."
 echo "Running cabal2nix and outputting to ${dconf2nix_derivation_file}..."
 
-cabal2nix --revision "$new_version" "https://github.com/gvolpe/dconf2nix.git" > "$dconf2nix_derivation_file"
+cabal2nix --maintainer "jtojnar" --revision "$new_version" "https://github.com/nix-community/dconf2nix.git" > "$dconf2nix_derivation_file"
 
 echo "Finished."
