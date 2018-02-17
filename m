From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetchurl: fail lazily
Date: Sat, 17 Feb 2018 15:36:41 +0000
Message-ID: <35075.patch.993f5f82617a@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075/commits/993f5f82617afb0f0452130adfcdf3eb9f6fdab9
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 0bf529caa75e..692948b655c3 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -108,9 +108,26 @@ let
     else if sha1   != "" then { outputHashAlgo = "sha1";   outputHash = sha1; }
     else throw "fetchurl requires a hash for fixed-output derivation: ${lib.concatStringsSep ", " urls_}";
 
+  valid = (builtins.tryEval urls_).success && (builtins.tryEval hash_).success;
+
 in
 
-stdenvNoCC.mkDerivation {
+if !valid
+then
+
+  # Fail lazily on invalid inputs. This allows some nifty tricks.
+  # For instance,
+  #
+  #   fetchurl ({
+  #     meta = { ... };
+  #     url = throw "unsupported on ${stdenv.system}";
+  #   } // optionalAttrs (stdenv.system == "x86_64-linux") {
+  #     url = ...;
+  #     sha256 = ...;
+  #   })
+
+  extendDerivation (urls_ != null && hash_ != null) ({ inherit meta; } // passthru) (derivation {})
+else stdenvNoCC.mkDerivation {
   name =
     if showURLs then "urls"
     else if name != "" then name
