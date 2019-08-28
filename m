From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dovecot_pigeonhole: apply patch for CVE-2019-11500
Date: Wed, 28 Aug 2019 16:24:06 +0000
Message-ID: <67639.patch.b788227dbc10@nixpkgs.nixlore.dev>
In-Reply-To: <67639@nixpkgs.nixlore.dev>
References: <67639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67639/commits/b788227dbc1052ff504112bab26be40446cb60b4
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mail/dovecot/plugins/pigeonhole/default.nix   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
index 0dc037a06ca7..59b68b7e99a7 100644
--- a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, dovecot, openssl }:
+{ stdenv, fetchurl, dovecot, openssl, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "dovecot-pigeonhole-${version}";
@@ -11,6 +11,19 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ dovecot openssl ];
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2019-11500-1.patch";
+      url = https://github.com/dovecot/pigeonhole/commit/7ce9990a5e6ba59e89b7fe1c07f574279aed922c.patch;
+      sha256 = "07l4m2wkqn910zb8d477q6asryfqzhbhxl4fl0w89s763maiam9v";
+    })
+    (fetchpatch {
+      name = "CVE-2019-11500-2.patch";
+      url = https://github.com/dovecot/pigeonhole/commit/4a299840cdb51f61f8d1ebc0210b19c40dfbc1cc.patch;
+      sha256 = "1p7jl3fcxr63yrgj5m11sbmbfnibrx5v9aifscn1wq858jnn8myf";
+    })
+  ];
+
   preConfigure = ''
     substituteInPlace src/managesieve/managesieve-settings.c --replace \
       ".executable = \"managesieve\"" \
