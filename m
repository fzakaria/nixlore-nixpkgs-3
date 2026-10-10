From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] srcOnly: do not keep meta.outputsToInstall
Date: Sat, 10 Oct 2026 20:49:55 +0000
Message-ID: <572595.patch.4ac09d5a04f7@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/4ac09d5a04f76e317ea76863ae51de8983e88fe8
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srcOnly sets the outputs to out only, and it already resets the
output variables and outputChecks that can name a removed output.
meta.outputsToInstall can name one too: with it, srcOnly of a package
that installs its doc output does not evaluate under checkMeta. Remove
it, so that it defaults to out.

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/build-support/src-only/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index bb91c6b4bba9..7b51e94e9177 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -74,6 +74,10 @@ let
     // lib.optionalAttrs (lib.isAttrs args.outputChecks or null) {
       # If the original derivation includes outputChecks for output we are removing, we need to reset it to an empty check.
       outputChecks = { };
+    }
+    // lib.optionalAttrs (args ? meta.outputsToInstall) {
+      # outputsToInstall may name an output we are removing, so let it default to out.
+      meta = removeAttrs args.meta [ "outputsToInstall" ];
     };
 in
 
@@ -86,7 +90,7 @@ in
 # that drvAttrs is equivalent to the arguments passed to mkDerivation.
 # See https://github.com/NixOS/nixpkgs/issues/269539.
 if lib.isDerivation attrs && attrs ? overrideAttrs then
-  attrs.overrideAttrs (_finalAttrs: prevAttrs: argsToOverride prevAttrs)
+  (attrs.out or attrs).overrideAttrs (_finalAttrs: prevAttrs: argsToOverride prevAttrs)
 else
   let
     # If we don't have overrideAttrs, it is extremely unlikely that we are seeing
