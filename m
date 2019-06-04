From: "fuwa" <fuwa25519@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altcoins.wownero: 0.5.0.2 -> 0.6.0.0
Date: Tue, 04 Jun 2019 00:08:50 +0000
Message-ID: <62643.patch.7488bf0e1942@nixpkgs.nixlore.dev>
In-Reply-To: <62643@nixpkgs.nixlore.dev>
References: <62643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62643/commits/7488bf0e1942bfab7aab98a6c8560de216a728f3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/wownero.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/wownero.nix b/pkgs/applications/altcoins/wownero.nix
index 6de12b099340..46dd24496d84 100644
--- a/pkgs/applications/altcoins/wownero.nix
+++ b/pkgs/applications/altcoins/wownero.nix
@@ -11,12 +11,13 @@ with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "wownero-${version}";
 
-  version = "0.5.0.2";
+  version = "0.6.0.0";
   src = fetchFromGitHub {
     owner = "wownero";
     repo = "wownero";
     rev    = "v${version}";
-    sha256 = "120cfkl2q8qgl3ajxfkkri9bxlnvmr1mhb1wvcigch1lqyflff1w";
+    sha256 = "1vy80cyz79mlr2msq6fx44rij0qp04bgxl6gzr6b1skiag4hnrqb";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ cmake pkgconfig git ];
