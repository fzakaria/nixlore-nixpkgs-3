From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] openssh_hpn: drop
Date: Mon, 28 Dec 2026 23:21:42 +0000
Message-ID: <608718.patch.ef3c0d97ef8d@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/ef3c0d97ef8d4992cf79ee1908353414144f04c0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/release-notes/rl-2705.section.md |  3 ++
 pkgs/by-name/op/openssh/generic.nix  |  4 +--
 pkgs/by-name/op/openssh/hpn.nix      | 45 ----------------------------
 pkgs/top-level/aliases.nix           |  2 ++
 pkgs/top-level/all-packages.nix      |  8 +----
 5 files changed, 7 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/op/openssh/hpn.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index ef71203d3a25..23eb9db0e497 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -38,6 +38,9 @@
 - `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
   On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
 
+- `openssh_hpn` and `openssh_hpnWithKerberos` have been removed because their patch is no longer maintained.
+  Use `openssh` or `opensshWithKerberos` instead.
+
 - `betaflight-configurator` has been renamed to `betaflight-app` and updated to 2026.12.1 following the upstream repository.
 
 - `comodoro` 3.0.0 brings breaking changes.
diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index 5c4df73f2643..807adda38307 100644
--- a/pkgs/by-name/op/openssh/generic.nix
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -4,7 +4,6 @@
   hash,
   extraDesc ? "",
   extraPatches ? _: [ ],
-  extraConfigureFlags ? [ ],
   maintainers ? _: [ ],
   extraPassthru ? _: { },
 }@args:
@@ -171,8 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
   ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
   ++ lib.optional withAudit "--with-audit=linux"
-  ++ lib.optional withSelinux "--with-selinux"
-  ++ extraConfigureFlags;
+  ++ lib.optional withSelinux "--with-selinux";
 
   buildFlags = [ "SSH_KEYSIGN=ssh-keysign" ];
 
diff --git a/pkgs/by-name/op/openssh/hpn.nix b/pkgs/by-name/op/openssh/hpn.nix
deleted file mode 100644
index dbb20bf8046b..000000000000
--- a/pkgs/by-name/op/openssh/hpn.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-import ./generic.nix {
-  pname = "openssh-with-hpn";
-  version = "10.7p2";
-  hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
-  extraDesc = " with high performance networking patches";
-
-  extraPatches =
-    fetchpatch:
-    let
-      urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/d238b2ef69a0084534ebf3a33c4b96a489e87453/security/openssh-portable/files";
-      noBlocklistdHpnGluePatch = "${urlBase}/extra-patch-no-blocklistd-hpn-glue";
-      hpnPatch = "${urlBase}/extra-patch-hpn";
-    in
-    [
-      # the blocklistd patch from FreeBSD ports is now required for HPN,
-      # unless we apply this HPN glue patch
-      (fetchpatch {
-        name = "ssh-no-blocklistd-hpn-glue.patch";
-        url = noBlocklistdHpnGluePatch;
-        extraPrefix = "";
-        hash = "sha256-QiPBQrcAQfFaFoTxY+mHoRO39+WTN1xTObEfE0i4mBM=";
-      })
-
-      # HPN Patch from FreeBSD ports
-      (fetchpatch {
-        name = "ssh-hpn-wo-channels.patch";
-        url = hpnPatch;
-        stripLen = 1;
-        excludes = [ "channels.c" ];
-        hash = "sha256-8MLBG+RzYIDOcM6IL8yR8osYT/6U6szW5APH6DHmaac=";
-      })
-
-      (fetchpatch {
-        name = "ssh-hpn-channels.patch";
-        url = hpnPatch;
-        extraPrefix = "";
-        includes = [ "channels.c" ];
-        hash = "sha256-pDLUbjv5XIyByEbiRAXC3WMUPKmn15af1stVmcvr7fE=";
-      })
-    ];
-
-  extraConfigureFlags = [ "--with-hpn" ];
-
-  maintainers = lib: with lib.maintainers; [ abbe ];
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7881b2651e5d..4188f5674127 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2202,6 +2202,8 @@ mapAliases {
   openmpCheckPhaseHook = warnAlias "'openmpCheckPhaseHook' has been renamed to 'checkPhaseThreadLimitHook' to reflect its handling of all known thread-limiting mechanisms during check phase" checkPhaseThreadLimitHook; # Added 2026-07-09
   openmw-tes3mp = throw "'openmw-tes3mp' has been removed due to lack of maintenance upstream"; # Added 2025-08-30
   openslp = throw "'openslp' has been removed because upstream has not released since 2013 and the package has an unfixable UDP reflection vulnerability (CVE-2023-29552)."; # Added 2026-09-02
+  openssh_hpn = throw "'openssh_hpn' has been removed because its patch is no longer maintained. Use 'openssh' instead."; # Added 2026-12-29
+  openssh_hpnWithKerberos = throw "'openssh_hpnWithKerberos' has been removed because its patch is no longer maintained. Use 'opensshWithKerberos' instead."; # Added 2026-12-29
   openssl_1_1 = throw "'openssl_1_1' has been removed, because it was end of life'"; # Added 2026-07-24
   openssl_3 = throw "'openssl_3' has been removed, because it was end of life"; # Added 2026-09-17
   openssl_3_0 = throw "'openssl_3_0' has been removed, because it was end of life"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8663bb5d0b88..7c5a0fdd1ccc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2262,7 +2262,7 @@ with pkgs;
   openscadPackages = lib.recurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });
 
   opensshPackages = dontRecurseIntoAttrs {
-    inherit openssh openssh_hpn openssh_gssapi;
+    inherit openssh openssh_gssapi;
   };
 
   opensshTest = openssh.tests.openssh;
@@ -2271,12 +2271,6 @@ with pkgs;
     withKerberos = true;
   };
 
-  openssh_hpn = callPackage ../by-name/op/openssh/hpn.nix { };
-
-  openssh_hpnWithKerberos = openssh_hpn.override {
-    withKerberos = true;
-  };
-
   openssh_gssapi = callPackage ../by-name/op/openssh/gssapi.nix {
     withKerberos = true;
   };
