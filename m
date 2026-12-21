From: "Ben McCann" <322311+benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.hypothesis: set CI only in check phases
Date: Mon, 21 Dec 2026 06:13:58 +0000
Message-ID: <605356.patch.0a041d6cb0c1@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/0a041d6cb0c11057ef383916521b889efd8aab68
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/python-modules/hypothesis/default.nix   | 5 +++++
 pkgs/development/python-modules/hypothesis/setup-hook.sh | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index f31279b145e4..1a6f58cd94d6 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -98,6 +98,9 @@ buildPythonPackage (finalAttrs: {
   # Hypothesis by default activates several "Health Checks", including one that fires if the builder is "too slow".
   # This check is disabled [1] if Hypothesis detects a CI environment, i.e. either `CI` or `TF_BUILD` is defined [2].
   # We set `CI=1` here using a setup hook to avoid spurious failures [3].
+  # The hook sets it only in the check phases, so that it does not leak into development shells,
+  # where other tools also read `CI` [4].
+  # TODO: set `HYPOTHESIS_CI` instead of `CI` once Hypothesis supports it [5].
   #
   # Example error message for reference:
   # hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Only produced 2 valid examples in 1.28 seconds (1 invalid ones and 0 exceeded maximum size). Try decreasing size of the data you're generating (with e.g. max_size or max_leaves parameters).
@@ -105,6 +108,8 @@ buildPythonPackage (finalAttrs: {
   # [1]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L816-L828
   # [2]: https://github.com/HypothesisWorks/hypothesis/blob/hypothesis-python-6.130.9/hypothesis-python/src/hypothesis/_settings.py#L756
   # [3]: https://github.com/NixOS/nixpkgs/issues/393637
+  # [4]: https://github.com/NixOS/nixpkgs/pull/535822
+  # [5]: https://github.com/HypothesisWorks/hypothesis/pull/5063
   setupHook = ./setup-hook.sh;
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/hypothesis/setup-hook.sh b/pkgs/development/python-modules/hypothesis/setup-hook.sh
index 90986ac8bff9..f41f962b7e4a 100644
--- a/pkgs/development/python-modules/hypothesis/setup-hook.sh
+++ b/pkgs/development/python-modules/hypothesis/setup-hook.sh
@@ -2,4 +2,5 @@ hypothesisActivateProfileForCI() {
     export CI=1
 }
 
-postHooks+=(hypothesisActivateProfileForCI)
+preCheckHooks+=(hypothesisActivateProfileForCI)
+preInstallCheckHooks+=(hypothesisActivateProfileForCI)
