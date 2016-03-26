From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] curl3: mark as broken
Date: Sat, 26 Mar 2016 12:24:23 +0000
Message-ID: <14216.patch.1f78d14028a6@nixpkgs.nixlore.dev>
In-Reply-To: <14216@nixpkgs.nixlore.dev>
References: <14216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14216/commits/1f78d14028a653829d6acca207a8ad3a8ae9520e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an ancient version of curl, that currently has 19 known vulnerabilities.
It is used by and was added to support only one package.
---
 pkgs/tools/networking/curl/7.15.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/curl/7.15.nix b/pkgs/tools/networking/curl/7.15.nix
index 356c9b4f32d2..56046d5423dd 100644
--- a/pkgs/tools/networking/curl/7.15.nix
+++ b/pkgs/tools/networking/curl/7.15.nix
@@ -74,5 +74,6 @@ stdenv.mkDerivation rec {
     homepage = "http://curl.haxx.se/";
     description = "A command line tool for transferring files with URL syntax";
     platforms = with stdenv.lib.platforms; allBut darwin;
+    broken = true;
   };
 }
