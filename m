From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/video/vcs/default.nix
Date: Sat, 04 Apr 2020 22:12:50 +0000
Message-ID: <84287.patch.6e3319cc950b@nixpkgs.nixlore.dev>
In-Reply-To: <84287@nixpkgs.nixlore.dev>
References: <84287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84287/commits/6e3319cc950b66816bd085b7fede69e24fca4679
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/applications/video/vcs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vcs/default.nix b/pkgs/applications/video/vcs/default.nix
index 97293d3dc0ac..0cbdeaaf6ff8 100644
--- a/pkgs/applications/video/vcs/default.nix
+++ b/pkgs/applications/video/vcs/default.nix
@@ -8,7 +8,8 @@ let
   runtimeDeps = [ coreutils ffmpeg gawk gnugrep gnused imagemagick mplayer utillinux ];
 in
 stdenv.mkDerivation {
-  name = "vcs-${version}";
+  pname = "vcs";
+  inherit version;
   src = fetchurl {
     url = "http://p.outlyer.net/files/vcs/vcs-${version}.bash";
     sha256 = "0nhwcpffp3skz24kdfg4445i6j37ks6a0qsbpfd3dbi4vnpa60a0";
