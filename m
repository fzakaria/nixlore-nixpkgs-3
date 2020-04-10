From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openarena: add community map pack
Date: Fri, 10 Apr 2020 00:39:55 +0000
Message-ID: <84868.patch.8d7d936affaf@nixpkgs.nixlore.dev>
In-Reply-To: <84868@nixpkgs.nixlore.dev>
References: <84868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84868/commits/8d7d936affaf02ef908a94f3f78290aafd146371
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download links on https://openarena.fandom.com/wiki/OACMP/Volume_1
don't have stable URLs, so I have uploaded the zip file to archive.org.
---
 pkgs/games/openarena/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
index 1e839c46f0fe..c0a0cf9d356e 100644
--- a/pkgs/games/openarena/default.nix
+++ b/pkgs/games/openarena/default.nix
@@ -10,6 +10,13 @@ stdenv.mkDerivation {
     sha256 = "0jmc1cmdz1rcvqc9ilzib1kilpwap6v0d331l6q53wsibdzsz3ss";
   };
 
+  # https://openarena.fandom.com/wiki/OACMP/Volume_1
+  communityMaps = fetchurl {
+    name = "oacmp-volume1-v3.zip";
+    urls = ["https://archive.org/download/openarena/oacmp-volume1-v3.zip"];
+    sha256 = "06z4cxp6mrcdxx3lra0v5n295a8mz6q13n173jcdlqyd1zgmqwvv";
+  };
+
   nativeBuildInputs = [ pkgs.unzip patchelf makeWrapper];
 
   installPhase = let
@@ -31,6 +38,10 @@ stdenv.mkDerivation {
     makeWrapper "${gameDir}/openarena.${arch}" "$out/bin/openarena" \
       --prefix LD_LIBRARY_PATH : "${libPath}"
     makeWrapper "${gameDir}/oa_ded.${arch}" "$out/bin/oa_ded"
+
+    cd openarena-0.8.8
+    unzip $communityMaps
+    rm -rf sources
   '';
 
   meta = {
