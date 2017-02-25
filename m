From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed iana-etc source URL and homepage
Date: Sat, 25 Feb 2017 12:05:13 +0000
Message-ID: <23167.patch.42353c5ae48f@nixpkgs.nixlore.dev>
In-Reply-To: <23167@nixpkgs.nixlore.dev>
References: <23167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23167/commits/42353c5ae48f54bbc666565bbc36f210823d8a88
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The homepage has moved years ago.
---
 pkgs/data/misc/iana-etc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/iana-etc/default.nix b/pkgs/data/misc/iana-etc/default.nix
index 6adb45758392..f20b992ab727 100644
--- a/pkgs/data/misc/iana-etc/default.nix
+++ b/pkgs/data/misc/iana-etc/default.nix
@@ -4,14 +4,14 @@ stdenv.mkDerivation rec {
   name = "iana-etc-2.30";
 
   src = fetchurl {
-    url = "http://sethwklein.net/projects/iana-etc/downloads/${name}.tar.bz2";
+    url = "http://sethwklein.net/${name}.tar.bz2";
     sha256 = "03gjlg5zlwsdk6qyw3v85l129rna5bpm4m7pzrp864h0n97qg9mr";
   };
 
   preInstall = "installFlags=\"PREFIX=$out\"";
 
   meta = {
-    homepage = http://sethwklein.net/projects/iana-etc/;
+    homepage = http://sethwklein.net/iana-etc;
     description = "IANA protocol and port number assignments (/etc/protocols and /etc/services)";
     platforms = stdenv.lib.platforms.unix;
   };
