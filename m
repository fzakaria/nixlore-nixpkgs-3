From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-slack: use goolm by default
Date: Wed, 16 Dec 2026 18:23:37 +0000
Message-ID: <603324.patch.9636ed4dfcd8@nixpkgs.nixlore.dev>
In-Reply-To: <603324@nixpkgs.nixlore.dev>
References: <603324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603324/commits/9636ed4dfcd85c3408082095485dd6643e81060e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-slack/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 588309f54178..04aa03330029 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -7,12 +7,10 @@
   versionCheckHook,
   testers,
   mautrix-slack,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
+  # Setting this option to false will disable the use of goolm and force the use
+  # of libolm for end-to-end encryption. goolm has become the default upstream
+  # since December 2026.
+  withGoolm ? true,
 }:
 buildGoModule (finalAttrs: {
   pname = "mautrix-slack";
