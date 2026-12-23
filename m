From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] toothspin: 0.7.1 -> 0.8.0
Date: Wed, 23 Dec 2026 16:08:20 +0000
Message-ID: <606534.patch.4a56a0bc7da8@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/4a56a0bc7da8337f0de4a3e7aae6b3b23c508466
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/to/toothspin/aiosendspin-11.patch | 35 -------------------
 pkgs/by-name/to/toothspin/package.nix         |  6 ++--
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/to/toothspin/aiosendspin-11.patch

diff --git a/pkgs/by-name/to/toothspin/aiosendspin-11.patch b/pkgs/by-name/to/toothspin/aiosendspin-11.patch
deleted file mode 100644
index 4e92fc9ccd38..000000000000
--- a/pkgs/by-name/to/toothspin/aiosendspin-11.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/src/toothspin/source.py b/src/toothspin/source.py
---- a/src/toothspin/source.py
-+++ b/src/toothspin/source.py
-@@ -17,4 +17,3 @@
- from aiosendspin.models.core import DeviceInfo
- from aiosendspin.models.player import SupportedAudioFormat
--from aiosendspin.models.source import ClientHelloSourceFeatures, ClientHelloSourceSupport
- from aiosendspin.models.types import AudioCodec, GoodbyeReason, Roles, SignalState
-@@ -131,7 +130,4 @@
-             )
-             if self._pin_pairing
-             else None,
--            source_support=ClientHelloSourceSupport(
--                features=ClientHelloSourceFeatures(line_sense=True)
--            ),
-         )
-diff --git a/tests/test_source_integration.py b/tests/test_source_integration.py
---- a/tests/test_source_integration.py
-+++ b/tests/test_source_integration.py
-@@ -11,6 +11,6 @@
- from aiosendspin.models.types import SignalState
- from aiosendspin.noise.keys import Identity, generate_psk, psk_id_for
--from aiosendspin.noise.trust_store import InMemoryServerPairingStore, PairingPsk
-+from aiosendspin.noise.trust_store import InMemoryServerPairingStore, PairingPsk, StagedPairingPsk
- from aiosendspin.server.roles.source.events import (
-     SourceSignalChangedEvent,
-     SourceStreamStartedEvent,
-@@ -65,3 +65,6 @@
-     pairing = PairingPsk(psk_id=psk_id_for(psk), psk=psk)
-     await source._store.set_pairing_psk(pairing)  # noqa: SLF001
--    await server_store.stage_pairing_psk(source.client.identity.peer_id, pairing)
-+    await server_store.stage_pairing_psk(
-+        source.client.identity.peer_id,
-+        StagedPairingPsk(psk_id=pairing.psk_id, psk=pairing.psk),
-+    )
diff --git a/pkgs/by-name/to/toothspin/package.nix b/pkgs/by-name/to/toothspin/package.nix
index 2665ff36b3ef..bc7afa1dd1ac 100644
--- a/pkgs/by-name/to/toothspin/package.nix
+++ b/pkgs/by-name/to/toothspin/package.nix
@@ -6,20 +6,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "toothspin";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eknoes";
     repo = "toothspin";
     tag = "v${version}";
-    hash = "sha256-NgZFL+EQumvlPy+y7yLnykz5DuxDjcTZrZwMs9HGRuk=";
+    hash = "sha256-AQWnATyfSGIamT/Fiod9ZvLrB8TNJszL9y/hhtRBZ98=";
   };
 
   pythonRelaxDeps = [ "aiosendspin" ];
 
-  patches = [ ./aiosendspin-11.patch ];
-
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
