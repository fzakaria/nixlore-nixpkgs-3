From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/81] python3Packages.truststore: don't propagate the test dependencies
Date: Sat, 26 Dec 2026 17:03:32 +0000
Message-ID: <607698.patch.a9f7d7e4a76b@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/a9f7d7e4a76bd2cfc26ac4fc95041b2069e9496c
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226170332.AeXV4uQ54V8wUrs6dD3fHrFn8TP0wrURykqexzpATFk@z>

The tests are already disabled with `doCheck = false`, so moving these
dependencies to test-only dependencies means that truststore can be
built with fewer dependencies in the derivation. This is helpful when
building for non-standard Python interpreter configurations like
free-threading, where some of the test dependencies can't be built yet.
---
 pkgs/development/python-modules/truststore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/truststore/default.nix b/pkgs/development/python-modules/truststore/default.nix
index 3b76fbfd0a2a..634caa498859 100644
--- a/pkgs/development/python-modules/truststore/default.nix
+++ b/pkgs/development/python-modules/truststore/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   build-system = [ flit-core_3 ];
 
-  dependencies = [
+  nativeCheckInputs = [
     aiohttp
     httpx
     pyopenssl
