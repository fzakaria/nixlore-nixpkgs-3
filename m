From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: save people's time by turning tests off in streaming-commons
Date: Sat, 03 May 2014 16:12:49 +0000
Message-ID: <2485.patch.2b9d24ddef23@nixpkgs.nixlore.dev>
In-Reply-To: <2485@nixpkgs.nixlore.dev>
References: <2485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2485/commits/2b9d24ddef2329f1545f5cf2a6516cc12b192608
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/streaming-commons/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/haskell/streaming-commons/default.nix b/pkgs/development/libraries/haskell/streaming-commons/default.nix
index dcef167cd82a..57ff7c0a47e1 100644
--- a/pkgs/development/libraries/haskell/streaming-commons/default.nix
+++ b/pkgs/development/libraries/haskell/streaming-commons/default.nix
@@ -10,6 +10,9 @@ cabal.mkDerivation (self: {
   testDepends = [
     async blazeBuilder deepseq hspec network QuickCheck text zlib
   ];
+
+  doCheck = false;
+
   meta = {
     homepage = "https://github.com/fpco/streaming-commons";
     description = "Common lower-level functions needed by various streaming data libraries";
