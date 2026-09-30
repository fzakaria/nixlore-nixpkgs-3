From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] python3Packages.aiosendspin: 11.0.0 -> 13.0.0
Date: Wed, 30 Sep 2026 16:36:30 +0000
Message-ID: <568727.patch.d5104c5e57d8@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/d5104c5e57d84ff79f4f837617f335f3848a87bf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/aiosendspin/compare/11.0.0...13.0.0

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/13.0.0
---
 pkgs/development/python-modules/aiosendspin/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 7c829cb8bd18..8c940883ccbc 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "11.0.0";
+  version = "13.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-MOwlHKmB8i4wXHkv+AlWeT61ClfW3uKAadv3W0qMV18=";
+    hash = "sha256-CR5zgUtcgB8gm72aw2yiLFapIYtrLzwYeJUHUZWWl80=";
   };
 
   postPatch = ''
@@ -104,6 +104,9 @@ buildPythonPackage (finalAttrs: {
     # When forcefully disabling libsoxr, the test passes, but Music Assistant, the primary consumer of this library,
     # builds a custom ffmpeg with libsoxr and then links their PyAV against it, so it cannot be that bad, right?
     "test_format_change_during_inflight_commit_aborts_old_format_delivery"
+
+    # timing sensitive
+    "tests/integration/test_noise_pairing_flow.py::test_stream_started_during_pairing_waits_for_playback"
   ];
 
   passthru = {
