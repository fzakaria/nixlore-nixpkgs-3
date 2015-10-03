From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig: 0.1.102 -> 0.2.0
Date: Sat, 03 Oct 2015 13:19:55 +0000
Message-ID: <10207.patch.4e56368c2e76@nixpkgs.nixlore.dev>
In-Reply-To: <10207@nixpkgs.nixlore.dev>
References: <10207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10207/commits/4e56368c2e76a74fbaf3b909d46f7d0615a9cc69
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sysdig/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index e2758e7c2b61..2430c58cbd4c 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -3,10 +3,10 @@ let
   inherit (stdenv.lib) optional optionalString;
   s = rec {
     baseName="sysdig";
-    version = "0.1.102";
+    version = "0.2.0";
     name="${baseName}-${version}";
     url="https://github.com/draios/sysdig/archive/${version}.tar.gz";
-    sha256 = "0mrz14wvcb8m8idr4iqbr3jmxfs7dlmh06n0q9fcfph75wkc5fp0";
+    sha256 = "1si156i0ny7jk536c6jfvaivhss3nn0f1ka9f4bqzsgrjjgy1bgg";
   };
   buildInputs = [
     cmake zlib luajit ncurses
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     inherit (s) version;
     description = ''A tracepoint-based system tracing tool for Linux (with clients for other OSes)'';
     license = licenses.gpl2;
-    maintainers = [maintainers.raskin];
+    maintainers = with maintainers; [raskin offline];
     platforms = platforms.linux ++ platforms.darwin;
     downloadPage = "https://github.com/draios/sysdig/releases";
   };
