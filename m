From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable network-transport-tcp tests, since it should depend on network-transport-tests-0.2.0.0 which is not released yet.
Date: Sat, 21 Jun 2014 10:01:49 +0000
Message-ID: <3032.patch.ac1726a52d9b@nixpkgs.nixlore.dev>
In-Reply-To: <3032@nixpkgs.nixlore.dev>
References: <3032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3032/commits/ac1726a52d9b5613ba5bc5ea821ba41f7acbc320
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/network-transport-tcp/default.nix  | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/network-transport-tcp/default.nix b/pkgs/development/libraries/haskell/network-transport-tcp/default.nix
index d75e83639f0c..4a564beb13be 100644
--- a/pkgs/development/libraries/haskell/network-transport-tcp/default.nix
+++ b/pkgs/development/libraries/haskell/network-transport-tcp/default.nix
@@ -1,4 +1,4 @@
-{ cabal, dataAccessor, network, networkTransport
+{ cabal, dataAccessor, network_2_4_1_2, networkTransport
 , networkTransportTests
 }:
 
@@ -6,8 +6,11 @@ cabal.mkDerivation (self: {
   pname = "network-transport-tcp";
   version = "0.4.0";
   sha256 = "1jjf1dj67a7l3jg3qgbg0hrjfnx1kr9n7hfvqssq7kr8sq1sc49v";
-  buildDepends = [ dataAccessor network networkTransport ];
-  testDepends = [ network networkTransport networkTransportTests ];
+  buildDepends = [ dataAccessor network_2_4_1_2 networkTransport ];
+  testDepends = [ network_2_4_1_2 networkTransport networkTransportTests ];
+  # tests should be enabled when network-transport-tests 0.2.0.0 released.
+  doCheck = false;
+
   meta = {
     homepage = "http://haskell-distributed.github.com";
     description = "TCP instantiation of Network.Transport";
