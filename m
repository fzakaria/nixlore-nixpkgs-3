From: =?utf-8?q?Christian_L=C3=BCtke-Stetzkamp?= <christian@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmasq: fix build with recent kernel
Date: Wed, 19 Feb 2020 12:29:00 +0000
Message-ID: <80531.patch.2797bc6dbfe7@nixpkgs.nixlore.dev>
In-Reply-To: <80531@nixpkgs.nixlore.dev>
References: <80531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80531/commits/2797bc6dbfe7136c301d112b27e21566251a4f33
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #80514
---
 pkgs/tools/networking/dnsmasq/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
index f224ab1ac935..82610e08f78b 100644
--- a/pkgs/tools/networking/dnsmasq/default.nix
+++ b/pkgs/tools/networking/dnsmasq/default.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
       url = "thekelleys.org.uk/gitweb/?p=dnsmasq.git;a=patch;h=ab73a746a0d6fcac2e682c5548eeb87fb9c9c82e";
       sha256 = "1hnixij3jp1p6zc3bx2dr92yyf9jp1ahhl9hiiq7bkbhbrw6mbic";
     })
+
+    # Fix build with recent kernels
+    (fetchpatch {
+      name = "fix-build-after-y2038-changes-in-glibc.patch";
+      url = "http://thekelleys.org.uk/gitweb/?p=dnsmasq.git;a=patch;h=3052ce208acf602f0163166dcefb7330d537cedb";
+      sha256 = "0ri9bn5ins4jvswvakpk8l8cmyzjfsn84rk0rrpbn1ayxm17hqh2";
+    })
   ];
 
   preBuild = ''
