From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iperf2: enable fastsampling config option
Date: Wed, 30 Jan 2019 13:42:21 +0000
Message-ID: <54938.patch.3bdd1156b873@nixpkgs.nixlore.dev>
In-Reply-To: <54938@nixpkgs.nixlore.dev>
References: <54938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54938/commits/3bdd1156b8738a1f504b17616b0722f63c9bad32
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ./configure --help

  --enable-fastsampling   enable support for 100 microsecond report intervals
---
 pkgs/tools/networking/iperf/2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
index 0c90047e05e4..9faa0f953510 100644
--- a/pkgs/tools/networking/iperf/2.nix
+++ b/pkgs/tools/networking/iperf/2.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
   };
 
   hardeningDisable = [ "format" ];
+  configureFlags = [ "--enable-fastsampling" ];
 
   meta = with stdenv.lib; {
     homepage = https://sourceforge.net/projects/iperf/;
