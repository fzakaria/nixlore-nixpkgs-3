From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: enable structuredAttrs by default
Date: Thu, 29 Oct 2026 11:37:06 +0000
Message-ID: <580477.patch.ca643f5737eb@nixpkgs.nixlore.dev>
In-Reply-To: <580477@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477/commits/ca643f5737eb1030e79b1c921837b36615ee7b71
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 3 +++
 pkgs/build-support/go/module.nix     | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 8e02800ced64..1af6453d4f84 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -85,6 +85,9 @@
 
 - `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
 
+- `buildGoModule` and versioned variants now enable `__structuredAttrs` by default. Out of tree packages broken by this change can explicitly disable `__structuredAttrs`.
+  Appending to `ldflags` at build time, as is common to add version information from `src`, should use bash's array syntax.
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - `sherpa-onnx` has been updated to 2.0, which no longer embeds espeak-ng and piper-phonemize. Text-to-speech callers that relied on piper models have to phonemize outside the library and pass `phoneme_codepoints` or `tokens` instead of `text`.
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index bafdb90cccf2..acfa790cc11c 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -73,6 +73,8 @@ lib.extendMkDerivation {
       # that won't run within the sandbox.
       buildTestBinaries ? false,
 
+      __structuredAttrs ? true,
+
       ...
     }@args:
     {
@@ -331,6 +333,7 @@ lib.extendMkDerivation {
         '';
 
       strictDeps = true;
+      inherit __structuredAttrs;
 
       inherit allowGoReference;
       disallowedReferences = lib.optional (!finalAttrs.allowGoReference) go;
