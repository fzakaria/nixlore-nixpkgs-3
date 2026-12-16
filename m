From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mautrix-signal: use goolm by default
Date: Wed, 16 Dec 2026 18:14:05 +0000
Message-ID: <603319.patch.39da6c8dae8d@nixpkgs.nixlore.dev>
In-Reply-To: <603319@nixpkgs.nixlore.dev>
References: <603319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603319/commits/39da6c8dae8d9ff6c9c8ba467c601928fb330ac3
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-signal/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index 9bf8586aeb25..3e856272c6f4 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -7,12 +7,10 @@
   libsignal-ffi,
   zlib,
   versionCheckHook,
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
 
 let
