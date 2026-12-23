From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/47] grype: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:35 +0000
Message-ID: <606552.patch.5cfbfade5214@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/5cfbfade5214349f415200b73594c497f7f8605c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grype/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index 799f100ca7a5..c0126c983ee4 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -67,9 +67,9 @@ buildGoModule (finalAttrs: {
     # grype version also displays the version of the syft library used
     # we need to grab it from the go.sum and add an ldflag for it
     SYFT_VERSION="$(grep "github.com/anchore/syft" go.sum -m 1 | awk '{print $2}')"
-    ldflags+=" -X main.syftVersion=$SYFT_VERSION"
-    ldflags+=" -X main.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X main.buildDate=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=("-X main.syftVersion=$SYFT_VERSION")
+    ldflags+=("-X main.gitCommit=$(cat COMMIT)")
+    ldflags+=("-X main.buildDate=$(cat SOURCE_DATE_EPOCH)")
   '';
 
   preCheck = ''
@@ -128,6 +128,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/grype completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Vulnerability scanner for container images and filesystems";
     homepage = "https://github.com/anchore/grype";
