From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pitivi: remove gst-python workaround
Date: Fri, 08 Sep 2017 19:48:11 +0000
Message-ID: <29131.patch.0d6d58d6c5ba@nixpkgs.nixlore.dev>
In-Reply-To: <29131@nixpkgs.nixlore.dev>
References: <29131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29131/commits/0d6d58d6c5ba5b95c3a39846cb9c2da027c1ad84
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With gst-python installing in the right library path, Pitivi is able
to find it out of the box.
---
 pkgs/applications/video/pitivi/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
index 2317765118f6..c2c64bfa4966 100644
--- a/pkgs/applications/video/pitivi/default.nix
+++ b/pkgs/applications/video/pitivi/default.nix
@@ -46,8 +46,6 @@ in stdenv.mkDerivation rec {
     dbus-python
   ]);
 
-  PYTHONPATH = "${python3Packages.gst-python}/lib/${python3Packages.python.sitePackages}";
-
   meta = with stdenv.lib; {
     description = "Non-Linear video editor utilizing the power of GStreamer";
     homepage    = "http://pitivi.org/";
