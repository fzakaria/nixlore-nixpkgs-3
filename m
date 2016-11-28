From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_matplotlib:_Fix_"attribute_=E2=80=98tkinter?= =?utf-8?q?=E2=80=99_missing"?=
Date: Mon, 28 Nov 2016 17:06:18 +0000
Message-ID: <20774.patch.44177794d253@nixpkgs.nixlore.dev>
In-Reply-To: <20774@nixpkgs.nixlore.dev>
References: <20774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20774/commits/44177794d253ea189e9aa9cde102085e76034f81
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tkinter` is not part of `python`, but of `pythonPackages`.
---
 pkgs/development/python-modules/matplotlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index a9dced9b6c4a..5ba813deba60 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     ]
     ++ stdenv.lib.optional enableGtk2 pygtk
     ++ stdenv.lib.optionals enableGtk3 [ cairo pycairo gtk3 gobjectIntrospection pygobject3 ]
-    ++ stdenv.lib.optionals enableTk [ python.tkinter tcl tk tkinter libX11 ];
+    ++ stdenv.lib.optionals enableTk [ tcl tk tkinter libX11 ];
 
   patches =
     [ ./basedirlist.patch ] ++
