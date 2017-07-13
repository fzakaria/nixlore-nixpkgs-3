From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] r-pbdZMQ: fix Darwin install
Date: Thu, 13 Jul 2017 15:15:47 +0000
Message-ID: <27358.patch.b9fa5d27ffe3@nixpkgs.nixlore.dev>
In-Reply-To: <27358@nixpkgs.nixlore.dev>
References: <27358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27358/commits/b9fa5d27ffe33793b70eb48fa686c7599f372550
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7354f5e5715d..3de25dd1478d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -281,6 +281,7 @@ let
     pbdMPI = [ pkgs.openmpi ];
     pbdNCDF4 = [ pkgs.netcdf ];
     pbdPROF = [ pkgs.openmpi ];
+    pbdZMQ = [ pkgs.which ];
     PKI = [ pkgs.openssl.dev ];
     png = [ pkgs.libpng.dev ];
     PopGenome = [ pkgs.zlib.dev ];
