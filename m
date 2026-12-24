From: "Romain Beauxis" <871060+toots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] liquidsoap: 2.4.6 -> 2.4.7
Date: Thu, 24 Dec 2026 09:41:23 +0000
Message-ID: <606832.patch.0ff70920edd6@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/0ff70920edd686ee369e6e8983b1a0817187e942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094123.Ad1kTfHF25-eMnVB-bu6eyBZsGw01Qm5zOkgvxmwHGQ@z>

(cherry picked from commit 9d9e4b02170b40504ffbf2297dff52659fe77559)
---
 pkgs/by-name/li/liquidsoap/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/liquidsoap/package.nix b/pkgs/by-name/li/liquidsoap/package.nix
index bc44ac4d3f29..6cfd590e522b 100644
--- a/pkgs/by-name/li/liquidsoap/package.nix
+++ b/pkgs/by-name/li/liquidsoap/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   makeWrapper,
-  fetchFromGitHub,
+  fetchurl,
   which,
   pkg-config,
   libjpeg,
@@ -26,13 +26,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "liquidsoap";
-  version = "2.4.6";
+  version = "2.4.7";
 
-  src = fetchFromGitHub {
-    owner = "savonet";
-    repo = "liquidsoap";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-N9aZ6IaasUyCf2wtU2eCMUoB7AJADbMgJ/M8oz2hOT4=";
+  src = fetchurl {
+    url = "https://github.com/savonet/liquidsoap-release-assets/releases/download/v${finalAttrs.version}/liquidsoap-${finalAttrs.version}.tar.gz";
+    hash = "sha256-iGpf3HlrVhR6DuWAYRV30pX+axgndLG5lNgkXMwcSw4=";
   };
 
   postPatch = ''
