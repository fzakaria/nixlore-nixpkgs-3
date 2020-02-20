From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitAndTools.gh: fix authentication
Date: Thu, 20 Feb 2020 04:50:16 +0000
Message-ID: <80604.patch.ea6df470e77a@nixpkgs.nixlore.dev>
In-Reply-To: <80604@nixpkgs.nixlore.dev>
References: <80604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80604/commits/ea6df470e77a57cb06a789f14d84f7bcfd4dc503
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gh/default.nix  | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
index 19f97e8994cf..7a8c6bc3b43e 100644
--- a/pkgs/applications/version-management/git-and-tools/gh/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gh/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildGoModule, installShellFiles }:
+{ lib, fetchFromGitHub, buildGoModule, installShellFiles, fetchpatch }:
 
 buildGoModule rec {
   pname = "gh";
@@ -27,6 +27,16 @@ buildGoModule rec {
     done
   '';
 
+  # should be in the next release
+  # https://github.com/cli/cli/issues/401#issuecomment-586918622
+  # https://github.com/cli/cli/issues/401#issuecomment-588261787
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/cli/cli/commit/213f4a5333c21020da030012979bd326a34fb28c.patch";
+      sha256 = "0sp52khbbq8cfxgqs77qzxrmi7zwb12dnqps5z8sk063y30i97zp";
+    })
+  ];
+
   meta = with lib; {
     description = "GitHub CLI tool";
     homepage = "https://cli.github.com/";
