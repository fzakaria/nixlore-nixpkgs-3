From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gst-python: Use correct package set
Date: Mon, 31 Jul 2017 16:37:30 +0000
Message-ID: <27805.patch.23272981863b@nixpkgs.nixlore.dev>
In-Reply-To: <27805@nixpkgs.nixlore.dev>
References: <27805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27805/commits/23272981863b0095765449f674b228376e1d1387
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously this was using pkgs.pythonPackages. This was leading to
a build with an incorrect version of python.

It might be worth having the `pythonPackages = self` attribute for
all pythonPackages instead of just specific packages as it is at the
moment.

This fixes packages which depend on the python3 version of gst-python
such as pitivi.
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ae21516f7df..a6ecad447b4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6438,6 +6438,7 @@ in {
 
   gst-python = callPackage ../development/libraries/gstreamer/python {
     gst-plugins-base = pkgs.gst_all_1.gst-plugins-base;
+    pythonPackages = self;
   };
 
   gtimelog = buildPythonPackage rec {
