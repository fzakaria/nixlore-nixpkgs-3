From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchGitHubRelease: add fetcher to get github release assets
Date: Wed, 15 Apr 2020 10:46:19 +0000
Message-ID: <85289.patch.e193c52d4858@nixpkgs.nixlore.dev>
In-Reply-To: <85289@nixpkgs.nixlore.dev>
References: <85289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85289/commits/e193c52d4858e2685d0003fcdc47e14c61d2761e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fetcher downloads release assets attached to a release tag on
github using fetchurl. This functionality was missing form
fetchFromGitHub, but not possible to integrate into it cleanly, since it
would complicate its behavior and also doesn't support private
repositories (without creating a GitHub app for it).
---
 pkgs/build-support/fetchgithub/release.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/build-support/fetchgithub/release.nix

diff --git a/pkgs/build-support/fetchgithub/release.nix b/pkgs/build-support/fetchgithub/release.nix
new file mode 100644
index 000000000000..06674946e9fb
--- /dev/null
+++ b/pkgs/build-support/fetchgithub/release.nix
@@ -0,0 +1,19 @@
+{ lib, fetchurl }:
+
+{ owner, repo, tag, asset
+, name ? "source"
+, githubBase ? "github.com"
+, ... }@args:
+
+# don't do fetchFromGitHub's job
+assert (asset != "${tag}.zip" && asset != "${tag}.tar.gz");
+
+let
+  baseUrl = "https://${githubBase}/${owner}/${repo}";
+  passthruAttrs = removeAttrs args [ "owner" "repo" "tag" "githubBase" "asset" ];
+  fetchArgs = {
+    inherit name;
+    url = "${baseUrl}/releases/download/${tag}/${asset}";
+    meta.homepage = baseUrl;
+  } // passthruAttrs;
+in fetchurl fetchArgs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53e4f676a17c..fae0228f1654 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -389,6 +389,8 @@ in
   fetchNuGet = callPackage ../build-support/fetchnuget { };
   buildDotnetPackage = callPackage ../build-support/build-dotnet-package { };
 
+  fetchGitHubRelease = callPackage ../build-support/fetchgithub/release.nix {};
+
   fetchgx = callPackage ../build-support/fetchgx { };
 
   resolveMirrorURLs = {url}: fetchurl {
