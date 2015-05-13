From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add noThrowOnBrokenOrUnfree config flag.
Date: Wed, 13 May 2015 11:57:39 +0000
Message-ID: <7830.patch.6944850970f3@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830/commits/6944850970f34ec38ff1d5058160503215c4dae5
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When true (or when NIXPKGS_NO_THROW_ON_BROKEN_OR_UNFREE is 1),
mkDerivation will not throw an error on a broken or unfree package,
instead it will hit a failed assertion.
---
 pkgs/stdenv/generic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 7efd2ead2f8f..c01eeceff670 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -15,6 +15,7 @@ let lib = import ../../../lib; in lib.makeOverridable (
 let
 
   allowUnfree = config.allowUnfree or false || builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1";
+  noThrowOnBrokenOrUnfree = config.noThrowOnBrokenOrUnfree or false || builtins.getEnv "NIXPKGS_NO_THROW_ON_BROKEN_OR_UNFREE" == "1";
 
   whitelist = config.whitelistedLicenses or [];
   blacklist = config.blacklistedLicenses or [];
@@ -104,6 +105,8 @@ let
       throwEvalHelp = unfreeOrBroken: whatIsWrong:
         assert builtins.elem unfreeOrBroken ["Unfree" "Broken" "blacklisted"];
 
+        if noThrowOnBrokenOrUnfree then false else
+
         throw ("Package ‘${attrs.name or "«name-missing»"}’ in ${pos''} ${whatIsWrong}, refusing to evaluate."
         + (lib.strings.optionalString (unfreeOrBroken != "blacklisted") ''
 
