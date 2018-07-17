From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: do jumbo builds
Date: Tue, 17 Jul 2018 12:08:48 +0000
Message-ID: <43658.patch.acc88544a1ba@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658/commits/acc88544a1baff06f2e82951cdad244bb3b7b0d0
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should decrease compile times, see [1].

[1] https://chromium.googlesource.com/chromium/src/+/lkcr/docs/jumbo.md
---
 pkgs/applications/networking/browsers/chromium/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index dbfd47534164..3f5c3d70572c 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -210,6 +210,7 @@ let
       use_gold = true;
       gold_path = "${stdenv.cc}/bin";
       is_debug = false;
+      use_jumbo_build = true;
 
       proprietary_codecs = false;
       use_sysroot = false;
