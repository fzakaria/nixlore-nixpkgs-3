From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gomuks: Use regenGoMod instead of a patch.
Date: Fri, 15 May 2020 02:02:28 +0000
Message-ID: <87855.patch.383b9e9ba2c4@nixpkgs.nixlore.dev>
In-Reply-To: <87855@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855/commits/383b9e9ba2c4c780b690e3ad82d308095aa356a2
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/gomuks/default.nix     |  8 +++-----
 .../instant-messengers/gomuks/gomod.patch     | 20 -------------------
 2 files changed, 3 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/gomuks/gomod.patch

diff --git a/pkgs/applications/networking/instant-messengers/gomuks/default.nix b/pkgs/applications/networking/instant-messengers/gomuks/default.nix
index c58940c6c32c..ed13a1172276 100644
--- a/pkgs/applications/networking/instant-messengers/gomuks/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gomuks/default.nix
@@ -4,9 +4,6 @@ buildGoModule rec {
   pname = "gomuks";
   version = "2020-03-20";
 
-  goPackagePath = "maunium.net/go/gomuks";
-  patches = [ ./gomod.patch ];
-
   src = fetchFromGitHub {
     owner = "tulir";
     repo = pname;
@@ -14,7 +11,8 @@ buildGoModule rec {
     sha256 = "0f7i88vrvl1xl4hmjplq3wwihqwijbgxy6nk5fkvc8pfmm5hsjcs";
   };
 
-  vendorSha256 = "0awiw41nzgp4gj9fd8lcgk880aa07n535jksn0ya1cmsgavcfbvc";
+  vendorSha256 = "0paaqiycgp8xg5kz4inqvxxgqjrn8i6qj2yh6yw377l7h6frf4yc";
+  regenGoMod = true;
 
   postInstall = ''
     cp -r ${
@@ -38,4 +36,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ tilpner emily ];
     platforms = platforms.unix;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/applications/networking/instant-messengers/gomuks/gomod.patch b/pkgs/applications/networking/instant-messengers/gomuks/gomod.patch
deleted file mode 100644
index ca8a32a4d2fb..000000000000
--- a/pkgs/applications/networking/instant-messengers/gomuks/gomod.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 75d4a09..ef2a7ef 100644
---- a/go.mod
-+++ b/go.mod
-@@ -9,13 +9,14 @@ require (
- 	github.com/lithammer/fuzzysearch v1.1.0
- 	github.com/lucasb-eyer/go-colorful v1.0.3
- 	github.com/mattn/go-runewidth v0.0.8
-+	github.com/nu7hatch/gouuid v0.0.0-20131221200532-179d4d0c4d8d // indirect
- 	github.com/petermattis/goid v0.0.0-20180202154549-b0b1615b78e5 // indirect
- 	github.com/pkg/errors v0.9.1
- 	github.com/rivo/uniseg v0.1.0
- 	github.com/russross/blackfriday/v2 v2.0.1
- 	github.com/sasha-s/go-deadlock v0.2.0
- 	github.com/shurcooL/sanitized_anchor_name v1.0.0 // indirect
--	github.com/stretchr/testify v1.5.1
-+    github.com/stretchr/testify v1.3.0
- 	go.etcd.io/bbolt v1.3.3
- 	golang.org/x/image v0.0.0-20200119044424-58c23975cae1
- 	golang.org/x/net v0.0.0-20200324143707-d3edc9973b7e
