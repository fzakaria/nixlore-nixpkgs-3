From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] srcOnly: do not keep meta.outputsToInstall
Date: Sat, 10 Oct 2026 20:49:55 +0000
Message-ID: <572595.patch.4d91e8f536ca@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595/commits/4d91e8f536ca9a6a3f58a576c892631205f52905
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srcOnly sets the outputs to out only, and it already resets the
output variables and outputChecks that can name a removed output.
meta.outputsToInstall can name one too: with it, srcOnly of a package
that installs its doc output does not evaluate under checkMeta. Remove
it, so that it defaults to out.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/build-support/src-only/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index bb91c6b4bba9..5691baebb6e9 100644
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
 
