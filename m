From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed build for plasma-nm
Date: Mon, 11 Aug 2014 12:50:30 +0000
Message-ID: <3538.patch.706f0345f7b8@nixpkgs.nixlore.dev>
In-Reply-To: <3538@nixpkgs.nixlore.dev>
References: <3538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3538/commits/706f0345f7b85d4aca44fd117539b49aefb4d9bf
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnm-qt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libnm-qt/default.nix b/pkgs/development/libraries/libnm-qt/default.nix
index 6e8545a3ba07..39e784fe89f3 100644
--- a/pkgs/development/libraries/libnm-qt/default.nix
+++ b/pkgs/development/libraries/libnm-qt/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation {
     networkmanager
   ];
 
+  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
+
   propagatedBuildInputs = [ libmm-qt ];
 
   src = fetchurl {
