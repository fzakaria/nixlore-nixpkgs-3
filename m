From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fetchurl: use "file" for name when filename is empty
Date: Sun, 27 May 2018 18:39:57 +0000
Message-ID: <41147.patch.3f0b1ea87b94@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147/commits/3f0b1ea87b9414024d1572b5771fb11bcf8411cc
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 721741b82acf..3fb33fb9ce3f 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -76,7 +76,8 @@ let
       filenameWithQuery = lib.last components;
       firstComponent = sep: str: builtins.head (lib.strings.splitString sep str);
       filename = firstComponent "&" (firstComponent "?" filenameWithQuery);
-    in filename;
+      filenameOrDefault = if filename == "" then "file" else filename;
+    in filenameOrDefault;
 in
 stdenvNoCC.mkDerivation {
   realBuilder = "builtin:fetchurl";
