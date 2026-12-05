From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/72] rPackages.dicomtk: fix missing sysdep
Date: Sat, 05 Dec 2026 20:29:13 +0000
Message-ID: <598093.patch.ec9306f5ad00@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/ec9306f5ad00d8b255ab047d08fa0f65bb147e37
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202913.cUT3nelbff37q39TmOCU3lQ1yMXEU51AJcleAxaNPjs@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 404ad8482334..a05320b5a580 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1561,6 +1561,7 @@ let
       libjpeg
       zlib
     ];
+    dicomtk = [ pkgs.zlib ];
     diffHic = with pkgs; [
       xz
       bzip2
