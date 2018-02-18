From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arpoison: fix darwin build
Date: Sun, 18 Feb 2018 13:35:42 +0000
Message-ID: <35109.patch.1e41147522bc@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109/commits/1e41147522bca3c1fcd693b1654971cce141b552
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/arpoison/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/arpoison/default.nix b/pkgs/tools/networking/arpoison/default.nix
index 59254c71a6af..b60b3059e050 100644
--- a/pkgs/tools/networking/arpoison/default.nix
+++ b/pkgs/tools/networking/arpoison/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "0krhszx3s0qwfg4rma5a51ak71nnd9xfs2ibggc3hwiz506s2x37";
   };
 
+  makeFlags = ["CC=cc"];
+
   installPhase = ''
     mkdir -p $out/bin $out/share/man/man8
     gzip arpoison.8
