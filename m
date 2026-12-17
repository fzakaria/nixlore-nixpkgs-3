From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: fix source and changelog URLs
Date: Thu, 17 Dec 2026 11:18:20 +0000
Message-ID: <603642.patch.3179f3fd7987@nixpkgs.nixlore.dev>
In-Reply-To: <603642@nixpkgs.nixlore.dev>
References: <603642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603642/commits/3179f3fd7987228657f49e64d5b76521df1a789c
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were originally using `https://git.taler.net`, but that stopped
working a while ago and we had to switch to `https://git-www.taler.net`.

Now, apparently the roles have been reversed as the latter is being used
for demo purposes, requiring a taler wallet to access and the former is
available again.

If the former stops working again, we can consider switching to
`git://git.taler.net`, which hopefully wouldn't have any of these
issues.
---
 pkgs/by-name/gn/gnunet-gtk/package.nix             | 2 +-
 pkgs/by-name/gn/gnunet-messenger-cli/package.nix   | 4 ++--
 pkgs/by-name/gn/gnunet/package.nix                 | 2 +-
 pkgs/by-name/li/libeufin/package.nix               | 2 +-
 pkgs/by-name/li/libgnunetchat/package.nix          | 6 +++---
 pkgs/by-name/ta/taldir/package.nix                 | 4 ++--
 pkgs/by-name/ta/taler-challenger/package.nix       | 6 +++---
 pkgs/by-name/ta/taler-depolymerization/package.nix | 4 ++--
 pkgs/by-name/ta/taler-exchange/package.nix         | 4 ++--
 pkgs/by-name/ta/taler-mdb/package.nix              | 4 ++--
 pkgs/by-name/ta/taler-merchant/package.nix         | 4 ++--
 pkgs/by-name/ta/taler-sync/package.nix             | 4 ++--
 pkgs/by-name/ta/taler-twister/package.nix          | 4 ++--
 pkgs/by-name/ta/taler-wallet-core/package.nix      | 4 ++--
 14 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/gn/gnunet-gtk/package.nix b/pkgs/by-name/gn/gnunet-gtk/package.nix
index d0266865963b..89de312e3eae 100644
--- a/pkgs/by-name/gn/gnunet-gtk/package.nix
+++ b/pkgs/by-name/gn/gnunet-gtk/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = gnunet.meta // {
     description = "GNUnet GTK User Interface";
-    homepage = "https://git-www.taler.net/gnunet-gtk.git";
+    homepage = "https://git.taler.net/gnunet/gnunet-gtk";
     # https://www.gnunet.org/en/news/2025-09-0.25.0.html
     broken = true;
   };
diff --git a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
index 0187ec9a7f79..cad800758b6d 100644
--- a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
+++ b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.3.1";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/messenger-cli.git";
+    url = "https://git.taler.net/messenger-cli.git";
     tag = "v${finalAttrs.version}";
     hash = "sha256-8Iby3IZXEZJ1dqVV62xDzXx/qq7JKhVtn6ZLb697ZSw=";
   };
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Decentralized, privacy-preserving networking framework for secure peer-to-peer communication";
-    homepage = "https://git-www.taler.net/messenger-cli.git";
+    homepage = "https://git.taler.net/gnunet/messenger-cli";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
index 68efcc0bfeb5..e7242dc08443 100644
--- a/pkgs/by-name/gn/gnunet/package.nix
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ pstn ];
     teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.unix;
-    changelog = "https://git-www.taler.net/gnunet.git/tree/NEWS/?h=v${finalAttrs.version}";
+    changelog = "https://git.taler.net/gnunet/gnunet/file/NEWS.html";
     # meson: "Can not run test applications in this cross environment." (for dane_verify_crt_raw)
     broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
index e6bb25489684..bd5bfa47b08b 100644
--- a/pkgs/by-name/li/libeufin/package.nix
+++ b/pkgs/by-name/li/libeufin/package.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false;
 
   meta = {
-    homepage = "https://git-www.taler.net/libeufin.git";
+    homepage = "https://git.taler.net/gnunet/libeufin";
     description = "Integration and sandbox testing for FinTech APIs and data formats";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ atemu ];
diff --git a/pkgs/by-name/li/libgnunetchat/package.nix b/pkgs/by-name/li/libgnunetchat/package.nix
index 7b6f1ad7529f..fc66f40202c1 100644
--- a/pkgs/by-name/li/libgnunetchat/package.nix
+++ b/pkgs/by-name/li/libgnunetchat/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.6.1";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/libgnunetchat.git";
+    url = "https://git.taler.net/libgnunetchat.git";
     tag = "v${finalAttrs.version}";
     hash = "sha256-FKFoIuGGPcYVRBrsqn1rnodRVCLAjLKlgZOs9v4H+8w=";
   };
@@ -58,8 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     pkgConfigModules = [ "gnunetchat" ];
     description = "Library for secure, decentralized chat using GNUnet network services";
-    homepage = "https://git-www.taler.net/libgnunetchat.git";
-    changelog = "https://git-www.taler.net/libgnunetchat.git/plain/ChangeLog?h=v${finalAttrs.version}";
+    homepage = "https://git.taler.net/gnunet/libgnunetchat";
+    changelog = "https://git.taler.net/gnunet/libgnunetchat/file/ChangeLog.html";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/ta/taldir/package.nix b/pkgs/by-name/ta/taldir/package.nix
index 7d9a680887cd..73799e8c8d0b 100644
--- a/pkgs/by-name/ta/taldir/package.nix
+++ b/pkgs/by-name/ta/taldir/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "1.0.5";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/taldir.git";
+    url = "https://git.taler.net/taldir.git";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ZKNkMV0IV6E+yCQeabGXpIQclx1S4YEgFn4whGXTaks=";
   };
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
   doCheck = false;
 
   meta = {
-    homepage = "https://git-www.taler.net/taldir.git";
+    homepage = "https://git.taler.net/taler/taldir";
     description = "Directory service to resolve wallet mailboxes by messenger addresses";
     teams = with lib.teams; [ ngi ];
     # themadbit will maintain after being added to maintainers
diff --git a/pkgs/by-name/ta/taler-challenger/package.nix b/pkgs/by-name/ta/taler-challenger/package.nix
index 26fa4ddc4bda..e81718ef4fb6 100644
--- a/pkgs/by-name/ta/taler-challenger/package.nix
+++ b/pkgs/by-name/ta/taler-challenger/package.nix
@@ -24,12 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.0";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/challenger.git";
+    url = "https://git.taler.net/challenger.git";
     tag = "v${finalAttrs.version}";
     hash = "sha256-oomrqpA/V2sNTRzFbHS7rnZdTIs8w+SRYsa9AYDFn5o=";
   };
 
-  # https://git-www.taler.net/challenger.git/tree/bootstrap
+  # https://git.taler.net/taler/challenger/file/bootstrap.html
   preAutoreconf = ''
     # Generate Makefile.am in contrib/
     pushd contrib
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "OAuth 2.0-based authentication service that validates user can receive messages at a certain address";
-    homepage = "https://git-www.taler.net/challenger.git";
+    homepage = "https://git.taler.net/taler/challenger";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ wegank ];
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/ta/taler-depolymerization/package.nix b/pkgs/by-name/ta/taler-depolymerization/package.nix
index b75005de1989..79091627db92 100644
--- a/pkgs/by-name/ta/taler-depolymerization/package.nix
+++ b/pkgs/by-name/ta/taler-depolymerization/package.nix
@@ -8,7 +8,7 @@ rustPlatform.buildRustPackage {
   version = "0-unstable-2024-06-17";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/depolymerization.git";
+    url = "https://git.taler.net/depolymerization.git";
     rev = "a0d27ac3bba22d4934ca9f7b244b0d9e45bb484f";
     hash = "sha256-HmQ/DPq/O6aODWms/bSsCVgBF7z246xxfYxiHrAkgYw=";
   };
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage {
 
   meta = {
     description = "Wire gateway for Bitcoin/Ethereum";
-    homepage = "https://git-www.taler.net/depolymerization.git/";
+    homepage = "https://git.taler.net/taler/depolymerization/";
     license = lib.licenses.agpl3Only;
     teams = [ lib.teams.ngi ];
   };
diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
index 0353f2beff15..e02b2a0876f4 100644
--- a/pkgs/by-name/ta/taler-exchange/package.nix
+++ b/pkgs/by-name/ta/taler-exchange/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.0";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/exchange.git";
+    url = "https://git.taler.net/exchange.git";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-FePuJUEa01E2jlAOdHryzkFwXqNcU+AkMKs1pamNJn8=";
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
       payment system.
     '';
     homepage = "https://www.taler.net/en/";
-    changelog = "https://git-www.taler.net/exchange.git/tree/ChangeLog?h=v${finalAttrs.version}";
+    changelog = "https://git.taler.net/taler/exchange/file/ChangeLog.html";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ astro ];
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/ta/taler-mdb/package.nix b/pkgs/by-name/ta/taler-mdb/package.nix
index 8f8074c20a30..361176ad71e6 100644
--- a/pkgs/by-name/ta/taler-mdb/package.nix
+++ b/pkgs/by-name/ta/taler-mdb/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.0";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/taler-mdb.git";
+    url = "https://git.taler.net/taler-mdb.git";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-bslsC/m75kt8JoIQPp53u64SxghwZloOHehctphpNwI=";
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   meta = {
-    homepage = "https://git-www.taler.net/taler-mdb.git";
+    homepage = "https://git.taler.net/taler/taler-mdb";
     description = "Sales integration with the Multi-Drop-Bus of Snack machines, NFC readers and QR code display";
     license = lib.licenses.agpl3Plus;
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/ta/taler-merchant/package.nix b/pkgs/by-name/ta/taler-merchant/package.nix
index 58f054243cb4..12b175cb239c 100644
--- a/pkgs/by-name/ta/taler-merchant/package.nix
+++ b/pkgs/by-name/ta/taler-merchant/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.0";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/merchant.git";
+    url = "https://git.taler.net/merchant.git";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-nrXokwZ0IFXAH3B12/FDAhhyE6JAiiJ59cuWLwLM684=";
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       to know the customer's physical address.
     '';
     homepage = "https://www.taler.net/en/";
-    changelog = "https://git-www.taler.net/merchant.git/tree/ChangeLog?h=v${finalAttrs.version}";
+    changelog = "https://git.taler.net/taler/merchant/file/ChangeLog.html";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ astro ];
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/ta/taler-sync/package.nix b/pkgs/by-name/ta/taler-sync/package.nix
index bbe43f6cb84b..421f168f94f3 100644
--- a/pkgs/by-name/ta/taler-sync/package.nix
+++ b/pkgs/by-name/ta/taler-sync/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.0";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/sync.git";
+    url = "https://git.taler.net/sync.git";
     tag = "v${finalAttrs.version}";
     hash = "sha256-1m26ORKsN0GHJWQ/5gtMO3x1ng+GsZK9Y80413vF5pI=";
   };
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Backup and synchronization service";
-    homepage = "https://git-www.taler.net/sync.git";
+    homepage = "https://git.taler.net/taler/sync";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ wegank ];
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
index 5829fcecc3b2..57c92ebab8a4 100644
--- a/pkgs/by-name/ta/taler-twister/package.nix
+++ b/pkgs/by-name/ta/taler-twister/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.0";
 
   src = fetchgit {
-    url = "https://git-www.taler.net/twister.git";
+    url = "https://git.taler.net/twister.git";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ir+kU9bCWwhqR88hmNHB5cm1DXOQowI5y6GdhWpX/L0=";
   };
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    homepage = "https://git-www.taler.net/twister.git";
+    homepage = "https://git.taler.net/taler/twister";
     description = "Fault injector for HTTP traffic";
     teams = with lib.teams; [ ngi ];
     maintainers = [ ];
diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 63494663bd29..fdd51982aa5f 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   # > Unrecognized git object type:
   # > Unable to checkout refs/tags/v1.5.10 from https://git-www.taler.net/taler-typescript-core.git.
   src = fetchgit {
-    url = "https://git-www.taler.net/taler-typescript-core.git";
+    url = "https://git.taler.net/taler-typescript-core.git";
     rev = "3816d089724c513299b62b20bdb88d94d5be67f5";
     hash = "sha256-/KxB4uBbJbnFUPAc6a++bfTwl2CM1ZYjxPTDYwRh21Q=";
   };
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
 
   meta = {
-    homepage = "https://git-www.taler.net/taler-typescript-core.git";
+    homepage = "https://git.taler.net/taler/taler-typescript-core";
     description = "CLI wallet for GNU Taler written in TypeScript and Anastasis Web UI";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.ngi ];
