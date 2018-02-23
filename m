From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] closureInfo: Report the total closure size.
Date: Fri, 23 Feb 2018 15:53:48 +0000
Message-ID: <35402.patch.adf8074abeed@nixpkgs.nixlore.dev>
In-Reply-To: <35402@nixpkgs.nixlore.dev>
References: <35402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35402/commits/adf8074abeed31453739dcecdd4f4a32c8c53eb6
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be useful for e.g. preallocating disk image sizes.
---
 pkgs/build-support/closure-info.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
index 54b1fe59b66d..96c37bccf2e9 100644
--- a/pkgs/build-support/closure-info.nix
+++ b/pkgs/build-support/closure-info.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation {
 
       mkdir $out
 
+      jq -r ".closure | map(.narSize) | add" < .attrs.json > $out/total-nar-size
       jq -r '.closure | map([.path, .narHash, .narSize, "", (.references | length)] + .references) | add | map("\(.)\n") | add' < .attrs.json | head -n -1 > $out/registration
       jq -r .closure[].path < .attrs.json > $out/store-paths
     '';
