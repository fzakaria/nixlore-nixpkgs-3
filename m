From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] bwidget: Add missing meta attributes.
Date: Sun, 09 Sep 2012 05:39:27 +0000
Message-ID: <127.patch.bd130c34ec81@nixpkgs.nixlore.dev>
In-Reply-To: <127@nixpkgs.nixlore.dev>
References: <127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127/commits/bd130c34ec81a9b14c9a2d7d7f2beb610f35a26c
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/bwidget/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
index b8aed94bb0be..31dc885bc433 100644
--- a/pkgs/development/libraries/bwidget/default.nix
+++ b/pkgs/development/libraries/bwidget/default.nix
@@ -21,4 +21,10 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ tcl ];
+
+  meta = {
+    homepage = "http://tcl.activestate.com/software/tcllib/";
+    description = "The BWidget toolkit is a high-level widget set for Tcl/Tk.";
+    license = stdenv.lib.licenses.tcltk;
+  };
 }
