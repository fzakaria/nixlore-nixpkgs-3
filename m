From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dependabot-cli: 1.97.0 -> 1.99.0
Date: Sun, 06 Dec 2026 22:05:08 +0000
Message-ID: <598485.patch.eb36bbac4414@nixpkgs.nixlore.dev>
In-Reply-To: <598485@nixpkgs.nixlore.dev>
References: <598485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598485/commits/eb36bbac4414363f4f9cdf4377d29e1032ccddaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dependabot-cli/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
index 9a1d04cb84cb..e1e3986745e8 100644
--- a/pkgs/by-name/de/dependabot-cli/package.nix
+++ b/pkgs/by-name/de/dependabot-cli/package.nix
@@ -12,20 +12,20 @@
 }:
 let
   pname = "dependabot-cli";
-  version = "1.97.0";
+  version = "1.99.0";
 
   # `tag` is what `dependabot` uses to find the relevant docker images.
   tag = "nixpkgs-dependabot-cli-${version}";
 
   # Get these hashes from
   # nix run nixpkgs#nix-prefetch-docker -- --image-name ghcr.io/dependabot/proxy --image-tag latest --final-image-name dependabot-update-job-proxy --final-image-tag ${tag}
-  updateJobProxy.imageDigest = "sha256:1a409718259fad78e1e579b082629066affe0c9c78a862344cc667c2381548f2";
-  updateJobProxy.hash = "sha256-eHiRqq/U5PQAK9qs2rt3lx2aTx8hzuWM4rfx3qldV7g=";
+  updateJobProxy.imageDigest = "sha256:34a3aa26d6030d26d0332063667f5ab5e61c86865ab4fef297c8bd376738353b";
+  updateJobProxy.hash = "sha256-1/MoCLiXIcf6lr1u9xmWSe7omldCbJosip7gNMgefIs=";
 
   # Get these hashes from
   # nix run nixpkgs#nix-prefetch-docker -- --image-name ghcr.io/dependabot/dependabot-updater-github-actions --image-tag latest --final-image-name dependabot-updater-github-actions --final-image-tag ${tag}
-  updaterGitHubActions.imageDigest = "sha256:971ef85970beb429463a232fe1396f6154f09142f51ea9328b63396dffa15f16";
-  updaterGitHubActions.hash = "sha256-E8SW3h8nAnCnMY8f3uF4tRST4lgyCQLJQ1HlEpKSPhk=";
+  updaterGitHubActions.imageDigest = "sha256:78b12c81475419dd43a0e2bd0d1d230b8408f9b7131e89194cd74e40dc237fea";
+  updaterGitHubActions.hash = "sha256-egFoPemgyhC6/vJM9OQR8L7Oe/z+q9GCEZhopQk+KiA=";
 in
 buildGoModule {
   inherit pname version;
@@ -34,7 +34,7 @@ buildGoModule {
     owner = "dependabot";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-QmDHfUv4UfudogDGOYr4QlpmeVX2FNt6HdzMgbE/sE4=";
+    hash = "sha256-CYDEUvmzSeQKnYckMrW1i6tCN2x9EunzIppGAAVBT/4=";
   };
 
   vendorHash = "sha256-19YGTvHC4+jqZC8niAsxl7gH57QPe7CrHakHP4WwrrM=";
