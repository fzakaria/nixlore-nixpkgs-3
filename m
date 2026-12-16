From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-gmessages: use goolm, drop libolm support
Date: Wed, 16 Dec 2026 17:42:11 +0000
Message-ID: <603297.patch.a375f1e2d2fe@nixpkgs.nixlore.dev>
In-Reply-To: <603297@nixpkgs.nixlore.dev>
References: <603297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603297/commits/a375f1e2d2fec33a9cd110cb43246d1e700db682
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md          |  2 ++
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 10 ----------
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..f15fe0add983 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -52,6 +52,8 @@
 
 - `egglog` has been updated from 0.4.0 to 3.0.0, with breaking language changes. See the [upstream changelog](https://github.com/egraphs-good/egglog/blob/v3.0.0/CHANGELOG.md).
 
+- `mautrix-gmessages` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - `sherpa-onnx` has been updated to 2.0, which no longer embeds espeak-ng and piper-phonemize. Text-to-speech callers that relied on piper models have to phonemize outside the library and pass `phoneme_codepoints` or `tokens` instead of `text`.
diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index af903b2d0412..3ba6f8296b5c 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -2,16 +2,9 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  olm,
   nix-update-script,
   testers,
   mautrix-gmessages,
-  # This option enables the use of an experimental pure-Go implementation of the
-  # Olm protocol instead of libolm for end-to-end encryption. Using goolm is not
-  # recommended by the mautrix developers, but they are interested in people
-  # trying it out in non-production-critical environments and reporting any
-  # issues they run into.
-  withGoolm ? false,
 }:
 
 buildGoModule (finalAttrs: {
@@ -35,9 +28,6 @@ buildGoModule (finalAttrs: {
     "main.Tag=${finalAttrs.tag}"
   ];
 
-  buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional (!withGoolm) "libolm";
-
   doCheck = true;
 
   passthru = {
