From: "Sebastian Korten" <Sebastian.Korten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ag (The Silver Searcher): building is already triggered by ./build.sh in configurePhase
Date: Fri, 25 Jul 2014 08:23:58 +0000
Message-ID: <3366.patch.f143bbb8967e@nixpkgs.nixlore.dev>
In-Reply-To: <3366@nixpkgs.nixlore.dev>
References: <3366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3366/commits/f143bbb8967e3f88bb7be41ea708e199b92f6fa7
X-GitHub-Login: FlashKorten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ag/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/ag/default.nix b/pkgs/tools/misc/ag/default.nix
index 80b537e5582b..3a62a936ec6d 100644
--- a/pkgs/tools/misc/ag/default.nix
+++ b/pkgs/tools/misc/ag/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   configureScript="./build.sh";
 
+  buildPhase=""; # is already triggered by ./build.sh in configurePhase
+
   meta = {
     homepage = "https://github.com/ggreer/the_silver_searcher";
     description = "The Silver Searcher is a highspeed replacement for 'ack' (which is a replacement for grep)";
