From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.opencv: remove
Date: Mon, 08 Jul 2019 02:43:23 +0000
Message-ID: <64430.patch.3ba59bdc7242@nixpkgs.nixlore.dev>
In-Reply-To: <64430@nixpkgs.nixlore.dev>
References: <64430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64430/commits/3ba59bdc7242cf71ad37656cb4d25a99fb3b8a8c
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell after a few days of searching, OpenCV's version 2
does not at all support Python version 3, and other distributions of
Python bindings for OpenCV v2.4.x that I could find do not support
Python3 for this version series.
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ec132264a99..eaee38ceaeb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1647,10 +1647,10 @@ in {
 
   openant = callPackage ../development/python-modules/openant { };
 
-  opencv = toPythonModule (pkgs.opencv.override {
+  opencv = disabledIf isPy3k (toPythonModule (pkgs.opencv.override {
     enablePython = true;
     pythonPackages = self;
-  });
+  }));
 
   opencv3 = toPythonModule (pkgs.opencv3.override {
     enablePython = true;
