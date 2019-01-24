From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: link with libgcc_s
Date: Thu, 24 Jan 2019 02:59:21 +0000
Message-ID: <54526.patch.ab1810bda54f@nixpkgs.nixlore.dev>
In-Reply-To: <54526@nixpkgs.nixlore.dev>
References: <54526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54526/commits/ab1810bda54f2e2f49ddb717893973e1fb41aca6
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 011b3a125ef2..e3fa1a05658b 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -35,6 +35,12 @@ stdenv.mkDerivation rec {
     ln -s $out/bin/tclsh${release} $out/bin/tclsh
   '';
 
+  ${if stdenv.hostPlatform.libc == "glibc"
+    && stdenv.cc.isGNU then "NIX_LDFLAGS" else null
+   } = [
+    "-lgcc_s"
+  ];
+
   meta = with stdenv.lib; {
     description = "The Tcl scription language";
     homepage = http://www.tcl.tk/;
