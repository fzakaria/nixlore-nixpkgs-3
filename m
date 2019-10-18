From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia_x11_beta: stable -> 440.26
Date: Fri, 18 Oct 2019 19:59:47 +0000
Message-ID: <71358.patch.a1adeee42156@nixpkgs.nixlore.dev>
In-Reply-To: <71358@nixpkgs.nixlore.dev>
References: <71358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71358/commits/a1adeee42156efb92a0dfd022bfa488866c26007
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 7 ++++++-
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 1 +
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index e3affca1220c..3db5939ba0cf 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -23,7 +23,12 @@ rec {
   stable = if stdenv.hostPlatform.system == "x86_64-linux" then stable_43x else legacy_390;
 
   # No active beta right now
-  beta = stable;
+  beta = generic {
+    version = "440.26";
+    sha256_64bit = "0ay3c4vhl8cqhl57vjar4p6v1nkh5zpvya41ag2sibj30spyg62z";
+    settingsSha256 = "1p9y1z2b7qcnn3gys1adrgx334pzsf8xjr34hlakqw8hfmr2cicl";
+    persistencedSha256 = "1rmsd1gr0nl1wrlmz7csv9hrd9pagyvksfscb3g75ak0y8f51ldk";
+  };
 
   stable_43x = generic {
     version = "435.21";
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index eeb7b99bbaae..39d27dc6241b 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -38,6 +38,7 @@ let
   self = stdenv.mkDerivation {
     name = "nvidia-x11-${version}${nameSuffix}";
 
+    IGNORE_MISSING_MODULE_SYMVERS = optionalString (kernel.meta.branch == "5.4") "1";
     builder = ./builder.sh;
 
     src =
