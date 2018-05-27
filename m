From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] format the name of derivation to remove query part
Date: Sun, 27 May 2018 18:39:56 +0000
Message-ID: <41147.patch.dea594ae0c74@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147/commits/dea594ae0c741e9f33f106ae5dcd2028340d95f2
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index b3740a219fb8..721741b82acf 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -71,7 +71,12 @@ let
     else if sha256 != "" then { outputHashAlgo = "sha256"; outputHash = sha256; }
     else if sha1   != "" then { outputHashAlgo = "sha1";   outputHash = sha1; }
     else throw "fetchurl requires a hash for fixed-output derivation: ${url}";
-  name_ = baseNameOf (toString url);
+  name_ = let
+      components = lib.strings.splitString "/" url;
+      filenameWithQuery = lib.last components;
+      firstComponent = sep: str: builtins.head (lib.strings.splitString sep str);
+      filename = firstComponent "&" (firstComponent "?" filenameWithQuery);
+    in filename;
 in
 stdenvNoCC.mkDerivation {
   realBuilder = "builtin:fetchurl";
