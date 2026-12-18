From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-filters: fix CVE-2025-64524
Date: Fri, 18 Dec 2026 19:42:10 +0000
Message-ID: <604367.patch.0605936aa85f@nixpkgs.nixlore.dev>
In-Reply-To: <604367@nixpkgs.nixlore.dev>
References: <604367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604367/commits/0605936aa85f420827f9ebcd58a3a75571715a05
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-filters/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cu/cups-filters/package.nix b/pkgs/by-name/cu/cups-filters/package.nix
index 0abca6114c34..8d2233e8feff 100644
--- a/pkgs/by-name/cu/cups-filters/package.nix
+++ b/pkgs/by-name/cu/cups-filters/package.nix
@@ -7,6 +7,7 @@
   dejavu_fonts,
   fetchFromGitHub,
   fetchpatch,
+  fetchpatch2,
   fontconfig,
   gawk,
   ghostscript,
@@ -71,6 +72,11 @@
           url = "https://github.com/OpenPrinting/cups-filters/commit/9871a50b5c1f9c2caa2754aac1f5db70c886021b.patch";
           hash = "sha256-Hu3nCHzX6K4tD7T5XIt0dh6GPQxmgfuHqbBXWfdXxoA=";
         })
+        (fetchpatch2 {
+          name = "CVE-2025-64524.patch";
+          url = "https://github.com/OpenPrinting/cups-filters/commit/0fe46c511e81062575b05936f804eb18c9f0a011.patch?full_index=1";
+          hash = "sha256-G6rKIHUz4hlccRXQytRSk4+nebinNTdgCLAWFawt8+Q=";
+        })
       ];
 
       strictDeps = true;
