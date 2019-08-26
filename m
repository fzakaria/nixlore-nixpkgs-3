From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.DeviceSerialPort: name -> pname
Date: Mon, 26 Aug 2019 07:48:30 +0000
Message-ID: <67481.patch.3d67ac24c3fb@nixpkgs.nixlore.dev>
In-Reply-To: <67481@nixpkgs.nixlore.dev>
References: <67481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67481/commits/3d67ac24c3fb81709f56015bffc7ca1ab45aeb60
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ce83fbd6e8d6..6180f6372e27 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14994,9 +14994,10 @@ let
   };
 
   DeviceSerialPort = buildPerlPackage rec {
-    name = "Device-SerialPort-1.04";
+    pname = "Device-SerialPort";
+    version = "1.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CO/COOK/${name}.tar.gz";
+      url = "mirror://cpan/authors/id/C/CO/COOK/${pname}-${version}.tar.gz";
       sha256 = "1mz9a2qzkz6fbz76wcwmp48h6ckjxpcazb70q03acklvndy5d4nk";
     };
     meta = with stdenv.lib; {
