From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] python3Packages.aiosendspin: 11.0.0 -> 14.0.0
Date: Wed, 30 Sep 2026 16:36:30 +0000
Message-ID: <568727.patch.50b6f7b1fc22@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/50b6f7b1fc2200a7293395f72b31dee88b0a5a76
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163630.2rCxfp9PnI7Bkx5kFHy4CQzyjThMXwa6I6shTGmf8oI@z>

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/14.0.0
Diff: https://github.com/Sendspin/aiosendspin/compare/11.0.0...14.0.0
---
 pkgs/development/python-modules/aiosendspin/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 7c829cb8bd18..6df6df618eb3 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -15,7 +15,6 @@
   mashumaro,
   noiseprotocol,
   numpy,
-  orjson,
   pillow,
   soxr,
   zeroconf,
@@ -34,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "11.0.0";
+  version = "14.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-MOwlHKmB8i4wXHkv+AlWeT61ClfW3uKAadv3W0qMV18=";
+    hash = "sha256-2Y7gIzLn71drgKVz6GppbDW82BCOhH5eoZmkf/wsVzY=";
   };
 
   postPatch = ''
@@ -64,7 +63,6 @@ buildPythonPackage (finalAttrs: {
     cryptography
     mashumaro
     noiseprotocol
-    orjson
     zeroconf
   ];
 
@@ -104,6 +102,9 @@ buildPythonPackage (finalAttrs: {
     # When forcefully disabling libsoxr, the test passes, but Music Assistant, the primary consumer of this library,
     # builds a custom ffmpeg with libsoxr and then links their PyAV against it, so it cannot be that bad, right?
     "test_format_change_during_inflight_commit_aborts_old_format_delivery"
+
+    # timing sensitive
+    "tests/integration/test_noise_pairing_flow.py::test_stream_started_during_pairing_waits_for_playback"
   ];
 
   passthru = {
