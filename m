From: "HeeL" <parizhskiy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix mkdir for fetchgx to not throw an exception
Date: Tue, 21 Mar 2017 13:30:26 +0000
Message-ID: <24166.patch.cd2627da0dab@nixpkgs.nixlore.dev>
In-Reply-To: <24166@nixpkgs.nixlore.dev>
References: <24166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24166/commits/cd2627da0dabdb5e856c43299bbf4e1b2fd28bdf
X-GitHub-Login: HeeL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgx/default.nix b/pkgs/build-support/fetchgx/default.nix
index c72bbec66321..6d209cec2549 100644
--- a/pkgs/build-support/fetchgx/default.nix
+++ b/pkgs/build-support/fetchgx/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   buildPhase = ''
     export GOPATH=$(pwd)/vendor
-    mkdir vendor
+    mkdir -p vendor
     gx install
   '';
 
