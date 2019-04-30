From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] thanos: remove bzr because 0.5.0 apparently doesn't need it anymore
Date: Tue, 30 Apr 2019 16:30:27 +0000
Message-ID: <60500.patch.e753322c4817@nixpkgs.nixlore.dev>
In-Reply-To: <60500@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500/commits/e753322c481707fa3d972260e46ab04fdc967807
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll leave in the support for overrideModAttrs because that can be
useful for other go packages.
---
 pkgs/servers/monitoring/thanos/default.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/servers/monitoring/thanos/default.nix b/pkgs/servers/monitoring/thanos/default.nix
index b7df978fd7a0..4bb7e8e037cd 100644
--- a/pkgs/servers/monitoring/thanos/default.nix
+++ b/pkgs/servers/monitoring/thanos/default.nix
@@ -1,11 +1,4 @@
-{ stdenv, runCommandNoCC, makeWrapper, buildGoModule, fetchFromGitHub, bazaar }:
-let
-  bazaarNoCertValidation =
-    runCommandNoCC "bzr-no-cert-validation" {
-      inherit bazaar;
-      buildInputs = [ makeWrapper ];
-    } "makeWrapper $bazaar/bin/bzr $out/bin/bzr --add-flags -Ossl.cert_reqs=none";
-in
+{ stdenv, buildGoModule, fetchFromGitHub }:
 buildGoModule rec {
   pname = "thanos";
   version = "0.5.0";
@@ -17,12 +10,6 @@ buildGoModule rec {
     sha256 = "0my0653mkb14m93s4x3nyf8khyljkvi5sq049lir8yqzqn7p1654";
   };
 
-  overrideModAttrs = oldAttrs : {
-    nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [
-      bazaarNoCertValidation
-    ];
-  };
-
   modSha256 = "1236cg00h8077fmvyddwjsnw85r69ac18b2chcpgzd85xdcaxavk";
 
   subPackages = "cmd/thanos";
