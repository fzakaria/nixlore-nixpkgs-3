From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] opensshPackages: expose top-level packages
Date: Wed, 30 Dec 2026 06:41:49 +0000
Message-ID: <609315.patch.2605857cdd9d@nixpkgs.nixlore.dev>
In-Reply-To: <609315@nixpkgs.nixlore.dev>
References: <609315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609315/commits/2605857cdd9d0b461800fcbf6b26723474762b30
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 889eb986e3c3117f66e5ee885e2c306f3041ee41)
---
 pkgs/tools/networking/openssh/common.nix |  2 +-
 pkgs/top-level/all-packages.nix          | 15 +++++----------
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 1f1d314b9ba4..319a0f8ecf43 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -28,7 +28,7 @@
   pkg-config,
   pam,
   libredirect,
-  etcDir ? null,
+  etcDir ? "/etc/ssh",
   withKerberos ? false,
   withLdns ? false,
   withSelinux ? false,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1832062839d..f8b5564f9efc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2319,28 +2319,23 @@ with pkgs;
 
   openscadPackages = lib.recurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });
 
-  opensshPackages = dontRecurseIntoAttrs (callPackage ../tools/networking/openssh { });
-
-  openssh = opensshPackages.openssh.override {
-    etcDir = "/etc/ssh";
+  opensshPackages = dontRecurseIntoAttrs {
+    inherit openssh openssh_hpn openssh_gssapi;
   };
 
+  inherit (callPackage ../tools/networking/openssh { }) openssh openssh_hpn;
+
   opensshTest = openssh.tests.openssh;
 
   opensshWithKerberos = openssh.override {
     withKerberos = true;
   };
 
-  openssh_hpn = opensshPackages.openssh_hpn.override {
-    etcDir = "/etc/ssh";
-  };
-
   openssh_hpnWithKerberos = openssh_hpn.override {
     withKerberos = true;
   };
 
-  openssh_gssapi = opensshPackages.openssh_gssapi.override {
-    etcDir = "/etc/ssh";
+  openssh_gssapi = (callPackage ../tools/networking/openssh { }).openssh_gssapi.override {
     withKerberos = true;
   };
 
