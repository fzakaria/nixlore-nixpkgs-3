From: "Sam Doshi" <sam@metal-fish.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onboard: Fix gobject-introspection
Date: Sun, 01 Sep 2019 13:06:26 +0000
Message-ID: <67884.patch.c005a49e3600@nixpkgs.nixlore.dev>
In-Reply-To: <67884@nixpkgs.nixlore.dev>
References: <67884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67884/commits/c005a49e3600d079fe7d790b15cd7940f0ac2a70
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/onboard/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
index de2f86e9f9a2..f9433ad40c09 100644
--- a/pkgs/applications/misc/onboard/default.nix
+++ b/pkgs/applications/misc/onboard/default.nix
@@ -91,6 +91,7 @@ in python3.pkgs.buildPythonApplication rec {
     wrapGAppsHook
     xorg.libXtst
     xorg.libxkbfile
+    gobject-introspection # Temporary fix, see https://github.com/NixOS/nixpkgs/issues/56943
   ] ++ stdenv.lib.optional atspiSupport at-spi2-core;
 
   nativeBuildInputs = [
