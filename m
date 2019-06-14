From: "Brian Jones" <bcj@alasconnect.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] habitat: 0.32.2 -> 0.82.0
Date: Fri, 14 Jun 2019 00:31:14 +0000
Message-ID: <63105.patch.e60c988b9f5e@nixpkgs.nixlore.dev>
In-Reply-To: <63105@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105/commits/e60c988b9f5eae5fe2c93ef6d632a0d29c393604
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/habitat/default.nix      | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
index 0c210dcc535b..c68c39cd465d 100644
--- a/pkgs/applications/networking/cluster/habitat/default.nix
+++ b/pkgs/applications/networking/cluster/habitat/default.nix
@@ -1,24 +1,22 @@
 { lib, fetchFromGitHub, rustPlatform, pkgconfig
-, libsodium, libarchive, openssl }:
+, libsodium, libarchive, openssl, zeromq }:
 
 with rustPlatform;
 
 buildRustPackage rec {
   name = "habitat-${version}";
-  version = "0.30.2";
+  version = "0.82.0";
 
   src = fetchFromGitHub {
     owner = "habitat-sh";
     repo = "habitat";
     rev = version;
-    sha256 = "0pqrm85pd9hqn5fwqjbyyrrfh4k7q9mi9qy9hm8yigk5l8mw44y1";
-  };
-
-  cargoSha256 = "1ahfm5agvabqqqgjsyjb95xxbc7mng1mdyclcakwp1m1qdkxx9p0";
+    sha256 = "00fq87kygvd6qmf9lclsblrr3c2m1gmfhpfxgzyzwyzgvh84m35k"; };
 
-  buildInputs = [ libsodium libarchive openssl ];
+  cargoSha256 = "04a48drfx6cz4m51iffhr472jb5ar5yfd2588qm5pkhdkmvv6kx2";
 
   nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ libsodium libarchive openssl zeromq ];
 
   cargoBuildFlags = ["--package hab"];
 
@@ -33,8 +31,7 @@ buildRustPackage rec {
     description = "An application automation framework";
     homepage = https://www.habitat.sh;
     license = licenses.asl20;
-    maintainers = [ maintainers.rushmorem ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
-    broken = true; # mark temporary as broken due git dependencies
+    maintainers = [ maintainers.boj maintainers.rushmorem ];
+    platforms = [ "x86_64-linux" ];
   };
 }
