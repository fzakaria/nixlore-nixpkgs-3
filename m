From: "Bojan Nikolic" <b.nikolic@mrao.cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swig: Avoid detection of system-wide TCL
Date: Thu, 04 Feb 2016 12:47:46 +0000
Message-ID: <12814.patch.67778aba1641@nixpkgs.nixlore.dev>
In-Reply-To: <12814@nixpkgs.nixlore.dev>
References: <12814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12814/commits/67778aba164173fbef01645d61b353375121b9fd
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Ubuntu 14.04.3 LTS with tcl8.6-dev:amd64 package installed the
current swig build will find the system-wide
/usr/lib/tcl8.6/tclConfig.sh and then fail to correctly configure
---
 pkgs/development/tools/misc/swig/3.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
index f93f7d6511db..e9394f32fbf7 100644
--- a/pkgs/development/tools/misc/swig/3.x.nix
+++ b/pkgs/development/tools/misc/swig/3.x.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf automake libtool bison ];
   buildInputs = [ pcre ];
 
+  configureFlags = "--without-tcl";
+
   postPatch = ''
     # Disable ccache documentation as it need yodl
     sed -i '/man1/d' CCache/Makefile.in
