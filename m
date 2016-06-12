From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Add in "wxWindows31" license.
Date: Sun, 12 Jun 2016 19:59:09 +0000
Message-ID: <16192.patch.2acea4c40260@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/2acea4c4026066d16c2575a7b1831ca68092b894
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add wxWindows31 license to licenses.nix
- set wxWidgets to that license
---
 lib/licenses.nix                                 | 5 +++++
 pkgs/development/libraries/wxWidgets/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 3708b1eb15cf..93ed1b2387e4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -495,6 +495,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Do What The F*ck You Want To Public License";
   };
 
+  wxWindows31 = spdx {
+    spdxId = "WXwindows";
+    fullName = "wxWindows Library Licence, Version 3.1";
+  };
+
   zlib = spdx {
     spdxId = "Zlib";
     fullName = "zlib License";
diff --git a/pkgs/development/libraries/wxWidgets/default.nix b/pkgs/development/libraries/wxWidgets/default.nix
index 63e1f44d3a4e..ef69bc1e8a69 100644
--- a/pkgs/development/libraries/wxWidgets/default.nix
+++ b/pkgs/development/libraries/wxWidgets/default.nix
@@ -71,5 +71,6 @@ stdenv.mkDerivation {
     homepage = "https://www.wxwidgets.org/";
     description = "wxWidgets is a C++ library that lets developers create applications for Windows, Mac OS X, Linux and other platforms with a single code base.";
     longDescription = "wxWidgets gives you a single, easy-to-use API for writing GUI applications on multiple platforms that still utilize the native platform's controls and utilities. Link with the appropriate library for your platform and compiler, and your application will adopt the look and feel appropriate to that platform. On top of great GUI functionality, wxWidgets gives you: online help, network programming, streams, clipboard and drag and drop, multithreading, image loading and saving in a variety of popular formats, database support, HTML viewing and printing, and much more.";
+    license = stdenv.lib.licenses.wxWindows31;
   };
 }
