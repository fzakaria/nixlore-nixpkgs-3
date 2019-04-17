From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] make-derivation: remove unneeded parens
Date: Wed, 17 Apr 2019 03:23:43 +0000
Message-ID: <59756.patch.0e31bfff53fc@nixpkgs.nixlore.dev>
In-Reply-To: <59756@nixpkgs.nixlore.dev>
References: <59756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59756/commits/0e31bfff53fc28bb2c77d73bf2f9900b3eb1c61b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 4e6b6bb5876b..f65a30258b6a 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -177,9 +177,9 @@ in rec {
            "__darwinAllowLocalNetworking"
            "__impureHostDeps" "__propagatedImpureHostDeps"
            "sandboxProfile" "propagatedSandboxProfile"])
-        // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
+        // lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version) {
           name = "${attrs.pname}-${attrs.version}";
-        } // (lib.optionalAttrs (isCross && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {
+        } // lib.optionalAttrs (isCross && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version))) {
           # Fixed-output derivations like source tarballs shouldn't get a host
           # suffix. But we have some weird ones with run-time deps that are
           # just used for their side-affects. Those might as well since the
@@ -244,7 +244,7 @@ in rec {
           enableParallelChecking = attrs.enableParallelChecking or true;
         } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != []) {
           NIX_HARDENING_ENABLE = enabledHardeningOptions;
-        } // lib.optionalAttrs (stdenv.buildPlatform.isDarwin) {
+        } // lib.optionalAttrs stdenv.buildPlatform.isDarwin {
           inherit __darwinAllowLocalNetworking;
           # TODO: remove lib.unique once nix has a list canonicalization primitive
           __sandboxProfile =
