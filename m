From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] pigeonhole: remove cve patches, as the latest released version includes them all
Date: Thu, 29 Aug 2019 15:05:14 +0000
Message-ID: <67698.patch.ef97ff2a0e32@nixpkgs.nixlore.dev>
In-Reply-To: <67698@nixpkgs.nixlore.dev>
References: <67698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67698/commits/ef97ff2a0e32d104769b13c83868630367899bdd
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mail/dovecot/plugins/pigeonhole/default.nix        | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
index 850c8cfdf1f8..038b97afaa0d 100644
--- a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
@@ -12,16 +12,6 @@ stdenv.mkDerivation rec {
   buildInputs = [ dovecot openssl ];
 
   patches = [
-    (fetchpatch {
-      name = "CVE-2019-11500-1.patch";
-      url = https://github.com/dovecot/pigeonhole/commit/7ce9990a5e6ba59e89b7fe1c07f574279aed922c.patch;
-      sha256 = "07l4m2wkqn910zb8d477q6asryfqzhbhxl4fl0w89s763maiam9v";
-    })
-    (fetchpatch {
-      name = "CVE-2019-11500-2.patch";
-      url = https://github.com/dovecot/pigeonhole/commit/4a299840cdb51f61f8d1ebc0210b19c40dfbc1cc.patch;
-      sha256 = "1p7jl3fcxr63yrgj5m11sbmbfnibrx5v9aifscn1wq858jnn8myf";
-    })
   ];
 
   preConfigure = ''
