From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fetchRepoProject: typo
Date: Sun, 26 Mar 2017 10:15:41 +0000
Message-ID: <24347.patch.50d964d105d3@nixpkgs.nixlore.dev>
In-Reply-To: <24347@nixpkgs.nixlore.dev>
References: <24347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24347/commits/50d964d105d3f9fa91e4f54c4a17302bdbde2064
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchrepoproject/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
index e8ec0c1f4d46..8c55db5372d9 100644
--- a/pkgs/build-support/fetchrepoproject/default.nix
+++ b/pkgs/build-support/fetchrepoproject/default.nix
@@ -16,7 +16,7 @@ let
     "--depth=1"
     #TODO: fetching clone.bundle seems to fail spectacularly inside a sandbox.
     "--no-clone-bundle"
-    (optionalString (createMirror != "") "--mirror")
+    (optionalString createMirror "--mirror")
     (optionalString useArchive "--archive")
     (optionalString (repoRepoURL != "") "--repo-url=${repoRepoURL}")
     (optionalString (repoRepoRev != "") "--repo-branch=${repoRepoRev}")
