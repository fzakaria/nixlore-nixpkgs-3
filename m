From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] buf: pin protobuf_36
Date: Sat, 12 Dec 2026 15:19:57 +0000
Message-ID: <601400.patch.fa994e82edfc@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/fa994e82edfc3e5da354e75361d29bd11f2584e0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151957.JZWBNDBwYHl_qq3XIFn12b8hymOPdnYP_zggCBY2KKw@z>

---
 pkgs/by-name/bu/buf/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buf/package.nix b/pkgs/by-name/bu/buf/package.nix
index 7d8e52c59877..06b0ed3fea86 100644
--- a/pkgs/by-name/bu/buf/package.nix
+++ b/pkgs/by-name/bu/buf/package.nix
@@ -2,7 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  protobuf,
+  # tests lock up with latest version
+  protobuf_36,
   git,
   testers,
   installShellFiles,
@@ -37,7 +38,7 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [
     git # Required for TestGitCloner
-    protobuf # Required for buftesting.GetProtocFilePaths
+    protobuf_36 # Required for buftesting.GetProtocFilePaths
   ];
 
   checkFlags = [
