From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caf: fix build on darwin
Date: Mon, 23 Dec 2019 03:32:45 +0000
Message-ID: <76206.patch.d0f6b1f5a3be@nixpkgs.nixlore.dev>
In-Reply-To: <76206@nixpkgs.nixlore.dev>
References: <76206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76206/commits/d0f6b1f5a3bee5f513414a9f1bbe90efd2bd056f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/caf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/caf/default.nix b/pkgs/development/libraries/caf/default.nix
index d491d80e6bd6..ecf991cb59ce 100644
--- a/pkgs/development/libraries/caf/default.nix
+++ b/pkgs/development/libraries/caf/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
   checkTarget = "test";
   preCheck = ''
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib
+    export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH:$PWD/lib
   '';
 
   meta = with stdenv.lib; {
