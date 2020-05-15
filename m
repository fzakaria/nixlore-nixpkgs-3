From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bazelisk: use regenGoMod instead of a patch
Date: Fri, 15 May 2020 02:02:30 +0000
Message-ID: <87855.patch.15e017f59179@nixpkgs.nixlore.dev>
In-Reply-To: <87855@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855/commits/15e017f591795e468ee9656bac5c59d40165f70b
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/bazelisk/default.nix |  7 +++----
 pkgs/development/tools/bazelisk/gomod.patch | 12 ------------
 2 files changed, 3 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/development/tools/bazelisk/gomod.patch

diff --git a/pkgs/development/tools/bazelisk/default.nix b/pkgs/development/tools/bazelisk/default.nix
index d59e409b5ddf..168cf5e4f98f 100644
--- a/pkgs/development/tools/bazelisk/default.nix
+++ b/pkgs/development/tools/bazelisk/default.nix
@@ -4,8 +4,6 @@ buildGoModule rec {
   pname = "bazelisk";
   version = "1.4.0";
 
-  patches = [ ./gomod.patch ];
-
   src = fetchFromGitHub {
     owner = "bazelbuild";
     repo = pname;
@@ -13,7 +11,8 @@ buildGoModule rec {
     sha256 = "14zp0bi0p1rfbx1pxi5y28ndxwbqbvfx0pvy3jh1mnx5qsii1gcq";
   };
 
-  vendorSha256 = "10156k90ky3znb9rxhy7zasskxmlcs5cn9f3xk25ana1c66vxszr";
+  vendorSha256 = "1333nq5cy4q105zj1qg3zxdn4ymfnq2cd1kg2r0d6qq2jab7iawh";
+  regenGoMod = true;
 
   buildFlagsArray = [ "-ldflags=-s -w -X main.BazeliskVersion=${version}" ];
 
@@ -26,4 +25,4 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ elasticdog ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/tools/bazelisk/gomod.patch b/pkgs/development/tools/bazelisk/gomod.patch
deleted file mode 100644
index e5ff46bfa7bf..000000000000
--- a/pkgs/development/tools/bazelisk/gomod.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 8eef134..54382cb 100644
---- a/go.mod
-+++ b/go.mod
-@@ -3,6 +3,7 @@ module github.com/bazelbuild/bazelisk
- go 1.14
- 
- require (
-+	github.com/bazelbuild/rules_go v0.22.4
- 	github.com/hashicorp/go-version v1.2.0
- 	github.com/mitchellh/go-homedir v1.1.0
- )
