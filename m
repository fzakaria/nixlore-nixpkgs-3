From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] pythonPackages.magic-wormhole-transit-relay: Fix tests.
Date: Mon, 04 Feb 2019 09:38:31 +0000
Message-ID: <55182.patch.db0ff32a38a7@nixpkgs.nixlore.dev>
In-Reply-To: <55182@nixpkgs.nixlore.dev>
References: <55182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55182/commits/db0ff32a38a73061dcfa1d31d515463c605e2724
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling Trial directly enables PyPy support, since our PyPy packages
only have a `pypy` binary rather than `python`.
---
 .../python-modules/magic-wormhole-transit-relay/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
index a553a3bf4335..5ddece686faf 100644
--- a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   checkInputs = [ mock ];
 
   checkPhase = ''
-    python -m twisted.trial wormhole_transit_relay
+    ${twisted}/bin/trial wormhole_transit_relay
   '';
 
   meta = with lib; {
