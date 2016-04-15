From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipsak: fix build by using --std=gnu89, backport to 16.03
Date: Fri, 15 Apr 2016 17:34:39 +0000
Message-ID: <14735.patch.0520f58246a4@nixpkgs.nixlore.dev>
In-Reply-To: <14735@nixpkgs.nixlore.dev>
References: <14735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14735/commits/0520f58246a4c8a0eb0021648cd521bd915e1d78
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sipsak/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/sipsak/default.nix b/pkgs/tools/networking/sipsak/default.nix
index 941e1d809ba1..852e80825b3d 100644
--- a/pkgs/tools/networking/sipsak/default.nix
+++ b/pkgs/tools/networking/sipsak/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     c-ares
   ];
 
+  NIX_CFLAGS_COMPILE = "--std=gnu89";
+
   src = fetchurl {
     url = "https://github.com/sipwise/sipsak/archive/mr${version}.tar.gz";
     sha256 = "769fe59966b1962b67aa35aad7beb9a2110ebdface36558072a05c6405fb5374";
