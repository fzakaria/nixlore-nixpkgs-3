From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rpcs3: build against the default llvm
Date: Fri, 01 Jan 2027 01:09:49 +0000
Message-ID: <610010.patch.c245711dbcd4@nixpkgs.nixlore.dev>
In-Reply-To: <610010@nixpkgs.nixlore.dev>
References: <610010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610010/commits/c245711dbcd40ae0d24ce76ba30a48ff947a3bec
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/rp/rpcs3/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 5147c52833a7..99c4f8cf0283 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -21,7 +21,7 @@
   python3,
   pugixml,
   protobuf_33,
-  llvm_22,
+  llvm,
   cubeb,
   opencv,
   enableDiscordRpc ? false,
@@ -136,7 +136,8 @@ stdenv.mkDerivation (finalAttrs: {
     pugixml
     sdl3
     protobuf_33
-    llvm_22
+    # Same version as Mesa's, mixing two versions crashes
+    llvm
     libsm
     opencv.cxxdev
     cubeb
