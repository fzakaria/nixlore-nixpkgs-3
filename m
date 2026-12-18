From: "Zackary Loevseth" <307867630+ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/92] freeswitch: 1.11.1 -> 1.11.5
Date: Fri, 18 Dec 2026 20:43:16 +0000
Message-ID: <604396.patch.b22c481ef784@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/b22c481ef78433bdc0645aabe11ae9e2c9660090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.11.5 drops the in-tree libsrtp and requires libsrtp2 and
sofia-sip >= 1.13.20.

Changelog: https://github.com/signalwire/freeswitch/releases/tag/v1.11.5
Assisted-by: Claude (Claude Opus 5.5)
(cherry picked from commit 469e033de3c83b77829f1dda23e7cdbe0cffa497)
---
 pkgs/by-name/fr/freeswitch/modules.nix |  1 -
 pkgs/by-name/fr/freeswitch/package.nix | 10 ++++++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freeswitch/modules.nix b/pkgs/by-name/fr/freeswitch/modules.nix
index d7497d812ea0..f7c25478e9c4 100644
--- a/pkgs/by-name/fr/freeswitch/modules.nix
+++ b/pkgs/by-name/fr/freeswitch/modules.nix
@@ -99,7 +99,6 @@ in
     bv = mk "codecs/mod_bv" [ ];
     clearmode = mk "codecs/mod_clearmode" [ ];
     codec2 = mk "codecs/mod_codec2" [ ];
-    com_g729 = mk "codecs/mod_com_g729" [ ];
     dahdi_codec = mk "codecs/mod_dahdi_codec" [ ];
     g723_1 = mk "codecs/mod_g723_1" [ ];
     g729 = mk "codecs/mod_g729" [ ];
diff --git a/pkgs/by-name/fr/freeswitch/package.nix b/pkgs/by-name/fr/freeswitch/package.nix
index fca7d3cf288c..15a704e14d18 100644
--- a/pkgs/by-name/fr/freeswitch/package.nix
+++ b/pkgs/by-name/fr/freeswitch/package.nix
@@ -21,6 +21,9 @@
   libsndfile,
   libtiff,
   libxcrypt,
+  miniupnpc,
+  libnatpmp,
+  srtp,
   callPackage,
   modules ? null,
   nixosTests,
@@ -109,12 +112,12 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeswitch";
-  version = "1.11.1";
+  version = "1.11.5";
   src = fetchFromGitHub {
     owner = "signalwire";
     repo = "freeswitch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uXn5MLEsGPfRzTQJ/v3Tq1yXVIWZQwNQIyvZulMxSqU=";
+    hash = "sha256-4KHcjP4XB+F/Bn34dEMUN6FIuVi7GbDAsJ8349XwJEc=";
   };
 
   postPatch = ''
@@ -154,6 +157,9 @@ stdenv.mkDerivation (finalAttrs: {
     libtiff
     libuuid
     libxcrypt
+    miniupnpc
+    libnatpmp
+    srtp
   ]
   ++ lib.unique (lib.concatMap (mod: mod.inputs) enabledModules);
 
