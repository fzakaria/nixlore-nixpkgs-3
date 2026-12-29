From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pounce: add NixOS test to passthru
Date: Tue, 29 Dec 2026 12:05:27 +0000
Message-ID: <608903.patch.bd16bd2c5ad9@nixpkgs.nixlore.dev>
In-Reply-To: <608903@nixpkgs.nixlore.dev>
References: <608903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608903/commits/bd16bd2c5ad944506db3f2ef1cf54a1672785aab
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/networking/pounce/default.nix | 4 ++--
 pkgs/by-name/po/pounce/package.nix                   | 5 +++++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pounce/default.nix b/nixos/modules/services/networking/pounce/default.nix
index 2f4397273712..f92ae54cef0a 100644
--- a/nixos/modules/services/networking/pounce/default.nix
+++ b/nixos/modules/services/networking/pounce/default.nix
@@ -111,8 +111,8 @@ in
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           ExecStart = "${getExe cfg.package} ${format.generate "pounce-${name}.conf" cfg'.settings}";
-          StateDirectory = "pounce";
-          Environment = [ "HOME=/var/lib/pounce" ];
+          StateDirectory = "pounce/${name}";
+          Environment = [ "HOME=/var/lib/pounce/${name}" ];
           DynamicUser = true;
           Restart = "on-failure";
         };
diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index a75a20d04953..e0f96d43b675 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   libretls,
+  nixosTests,
   openssl,
   fetchzip,
   pkg-config,
@@ -39,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=$(out)"
   ];
 
+  passthru.tests = {
+    nixos = nixosTests.pounce;
+  };
+
   meta = {
     homepage = "https://code.causal.agency/june/pounce";
     description = "Simple multi-client TLS-only IRC bouncer";
