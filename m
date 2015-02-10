From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsm: seperate build phases
Date: Tue, 10 Feb 2015 16:00:21 +0000
Message-ID: <6284.patch.2be3284404bd@nixpkgs.nixlore.dev>
In-Reply-To: <6284@nixpkgs.nixlore.dev>
References: <6284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6284/commits/2be3284404bdeb641852dad196bc0d7942c70998
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gsm/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gsm/default.nix b/pkgs/development/libraries/gsm/default.nix
index f13d055520be..71fc0397aa6a 100644
--- a/pkgs/development/libraries/gsm/default.nix
+++ b/pkgs/development/libraries/gsm/default.nix
@@ -10,10 +10,16 @@ stdenv.mkDerivation rec {
     sha256 = "1bcjl2h60gvr1dc5a963h3vnz9zl6n8qrfa3qmb2x3229lj1iiaj";
   };
 
-  preConfigure = ''
+  patchPhase = ''
     sed -e 's,$(GSM_INSTALL_ROOT)/inc,$(GSM_INSTALL_ROOT)/include/gsm,' -i Makefile
+  '';
+
+  makeFlags = [
+    ''INSTALL_ROOT=$(out)''
+  ];
+
+  preInstall = ''
     mkdir -p "$out/"{bin,lib,man/man1,man/man3,include/gsm}
-    makeFlags="$makeFlags INSTALL_ROOT=$out"
   '';
 
   parallelBuild = false;
