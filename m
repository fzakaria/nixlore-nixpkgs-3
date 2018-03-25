From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opal: build with gcc6
Date: Sun, 25 Mar 2018 17:09:28 +0000
Message-ID: <37776.patch.001db3951d28@nixpkgs.nixlore.dev>
In-Reply-To: <37776@nixpkgs.nixlore.dev>
References: <37776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37776/commits/001db3951d2817af4707bb87eef2536bd445cfd4
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build on gcc7 failed with
"Error: call of overloaded 'abs(unsigned int)' is ambiguous"
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8de01dff6133..f6faf9b15c94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10809,6 +10809,7 @@ with pkgs;
 
   opal = callPackage ../development/libraries/opal {
     ffmpeg = ffmpeg_2;
+    stdenv = overrideCC stdenv gcc6;
   };
 
   openh264 = callPackage ../development/libraries/openh264 { };
