From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] minisat: fix build with gcc9
Date: Tue, 03 Sep 2019 20:40:39 +0000
Message-ID: <68029.patch.6c3f824540ce@nixpkgs.nixlore.dev>
In-Reply-To: <68029@nixpkgs.nixlore.dev>
References: <68029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68029/commits/6c3f824540ce27903617be3c81dea8d4b2df5b3e
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/minisat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/minisat/default.nix b/pkgs/applications/science/logic/minisat/default.nix
index 34051a1da404..0c4a8a156ed4 100644
--- a/pkgs/applications/science/logic/minisat/default.nix
+++ b/pkgs/applications/science/logic/minisat/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
     [ ./darwin.patch ]
     ++ stdenv.lib.optionals stdenv.cc.isClang [ ./clang.diff ];
 
+  NIX_CFLAGS_COMPILE = "-fpermissive";
+
   buildInputs = [ zlib ];
 
   preBuild = "cd simp";
