From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] firectl: use regenGoMod instead of a patch
Date: Fri, 15 May 2020 02:02:29 +0000
Message-ID: <87855.patch.081362f79ddf@nixpkgs.nixlore.dev>
In-Reply-To: <87855@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855/commits/081362f79ddf93280ccb3752dd4867d5a7de1d5f
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/firectl/default.nix            |  7 +++----
 .../virtualization/firectl/gomod.patch            | 15 ---------------
 2 files changed, 3 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/firectl/gomod.patch

diff --git a/pkgs/applications/virtualization/firectl/default.nix b/pkgs/applications/virtualization/firectl/default.nix
index 47ae4637b57e..5905c772d222 100644
--- a/pkgs/applications/virtualization/firectl/default.nix
+++ b/pkgs/applications/virtualization/firectl/default.nix
@@ -4,8 +4,6 @@ buildGoModule rec {
   pname = "firectl";
   version = "0.1.0";
 
-  patches = [ ./gomod.patch ];
-
   src = fetchFromGitHub {
     owner = "firecracker-microvm";
     repo = pname;
@@ -13,7 +11,8 @@ buildGoModule rec {
     sha256 = "1ni3yx4rjhrkqk2038c6hkb2jwsdj2llx233wd5wgpvb6c57652p";
   };
 
-  vendorSha256 = "1xbpck1gvzl75xgrajf5yzl199l4f2f6j3mac5586i7b00b9jxqj";
+  regenGoMod = true;
+  vendorSha256 = "156bcnc0z6pbcaa75prd4xjdpkg80gdz7wwpb1z86nmj09skavni";
 
   meta = with stdenv.lib; {
     description = "A command-line tool to run Firecracker microVMs";
@@ -22,4 +21,4 @@ buildGoModule rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ xrelkd ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/applications/virtualization/firectl/gomod.patch b/pkgs/applications/virtualization/firectl/gomod.patch
deleted file mode 100644
index 96c65e728221..000000000000
--- a/pkgs/applications/virtualization/firectl/gomod.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 1044001..7bafeda 100644
---- a/go.mod
-+++ b/go.mod
-@@ -1,7 +1,10 @@
- module github.com/firecracker-microvm/firectl
- 
-+go 1.14
-+
- require (
- 	github.com/firecracker-microvm/firecracker-go-sdk v0.15.1
-+	github.com/go-openapi/strfmt v0.17.1
- 	github.com/jessevdk/go-flags v1.4.0
- 	github.com/pkg/errors v0.8.0
- 	github.com/sirupsen/logrus v1.1.1
