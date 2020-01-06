From: "Andrew J. Hesford" <ajh@sideband.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pam_gnupg: fbd75b7 -> unstable-2019-12-06
Date: Mon, 06 Jan 2020 03:06:22 +0000
Message-ID: <77002.patch.12faef6c34db@nixpkgs.nixlore.dev>
In-Reply-To: <77002@nixpkgs.nixlore.dev>
References: <77002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77002/commits/12faef6c34dbdefe76cf1e8b3e4fc3fa0285a34b
X-GitHub-Login: ahesford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace tabs with spaces and change unstable version numbering
---
 nixos/modules/security/pam.nix               | 10 +++++-----
 pkgs/os-specific/linux/pam_gnupg/default.nix |  4 +++-
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 207d7ac4d757..e85119b0e459 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -361,15 +361,15 @@ let
           # We use try_first_pass the second time to avoid prompting password twice
           (optionalString (cfg.unixAuth &&
           (config.security.pam.enableEcryptfs
-	    || config.security.pam.enableGnupg
+            || config.security.pam.enableGnupg
             || cfg.pamMount
             || cfg.enableKwallet
             || cfg.enableGnomeKeyring
             || cfg.googleAuthenticator.enable
             || cfg.duoSecurity.enable)) ''
               auth required pam_unix.so ${optionalString cfg.allowNullPassword "nullok"} likeauth
-	      ${optionalString config.security.pam.enableGnupg
-	        "auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"}
+              ${optionalString config.security.pam.enableGnupg
+                "auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"}
               ${optionalString config.security.pam.enableEcryptfs
                 "auth optional ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so unwrap"}
               ${optionalString cfg.pamMount
@@ -441,8 +441,8 @@ let
               "session optional ${pkgs.otpw}/lib/security/pam_otpw.so"}
           ${optionalString cfg.startSession
               "session optional ${pkgs.systemd}/lib/security/pam_systemd.so"}
-	  ${optionalString config.security.pam.enableGnupg
-	      "session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"}
+          ${optionalString config.security.pam.enableGnupg
+              "session optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so"}
           ${optionalString cfg.forwardXAuth
               "session optional pam_xauth.so xauthpath=${pkgs.xorg.xauth}/bin/xauth systemuser=99"}
           ${optionalString (cfg.limits != [])
diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
index c14ee2910970..229ccbf1ffc1 100644
--- a/pkgs/os-specific/linux/pam_gnupg/default.nix
+++ b/pkgs/os-specific/linux/pam_gnupg/default.nix
@@ -1,7 +1,9 @@
 { stdenv, fetchgit, autoreconfHook, gnupg, pam } :
 
 stdenv.mkDerivation rec {
-  name = "pam_gnupg-fbd75b7";
+  pname = "pam_gnupg";
+  version = "unstable-2019-12-06";
+
   src = fetchgit {
     url = https://github.com/cruegge/pam-gnupg;
     rev = "fbd75b720877e4cf94e852ce7e2b811feb330bb5";
