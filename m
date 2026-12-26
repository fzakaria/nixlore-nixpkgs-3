From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] deluge: fix pname for pythonMetadataCheckPhase
Date: Sat, 26 Dec 2026 20:32:07 +0000
Message-ID: <607759.patch.e608ea1e9440@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/e608ea1e9440aed56d85d04061ba8178ee916d2a
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Executing pythonMetadataCheckPhase
No package metadata was found for deluge-gtk
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, i…
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```
---
 pkgs/applications/networking/p2p/deluge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 5c196c423b4a..1ecc7e7ad429 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -125,7 +125,7 @@ let
 in
 rec {
   deluge-gtk = generic {
-    pname = "deluge-gtk";
+    pname = "deluge";
     withGUI = true;
   };
   deluged = generic {
