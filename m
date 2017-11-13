From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] common-updater: use nix-prefetch-url to get new hash
Date: Mon, 13 Nov 2017 21:07:39 +0000
Message-ID: <31627.patch.fd0c613668a4@nixpkgs.nixlore.dev>
In-Reply-To: <31627@nixpkgs.nixlore.dev>
References: <31627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31627/commits/fd0c613668a42f407f469ac8f99c1bc728898f79
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that way the downloaded archive is not discarded.
---
 pkgs/common-updater/scripts/update-source-version | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index 13f8adf56771..914e8c168ceb 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -72,9 +72,7 @@ fi
 
 # If new hash not given on the command line, recalculate it ourselves.
 if [ -z "$newHash" ]; then
-    nix-build --no-out-link -A "$attr.src" 2>"$attr.fetchlog" >/dev/null || true
-    # FIXME: use nix-build --hash here once https://github.com/NixOS/nix/issues/1172 is fixed
-    newHash=$(tail -n2 "$attr.fetchlog" | grep "output path .* has .* hash .* when .* was expected" | head -n1 | tr -dc '\040-\177' | awk '{ print $(NF-4) }')
+    newHash=$(nix-prefetch-url -A "$attr.src" 2>"$attr.fetchlog")
 fi
 
 if [ -z "$newHash" ]; then
