From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] Set the linux kernel timestamp properly.
Date: Tue, 15 Apr 2014 14:02:42 +0000
Message-ID: <2281.patch.f97b73b77d4b@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/f97b73b77d4be9abd72accceebc31db44b2ebe71
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix       | 1 +
 pkgs/os-specific/linux/kernel/manual-config.nix | 7 +++----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 800af8355e30..a15425490fa3 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -58,6 +58,7 @@ let
     arch = stdenv.platform.kernelArch;
 
     useFakeTime = 1;
+    KBUILD_BUILD_TIMESTAMP = 0;
     crossAttrs = let
         cp = stdenv.cross.platform;
       in {
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 6d9baed7f2dd..6501661a6256 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -104,10 +104,9 @@ let
         buildFlagsArray+=("KBUILD_BUILD_TIMESTAMP=Thu Jan 1 00:00:01 UTC 1970")
       '';
 
-      buildFlags = [
-        "KBUILD_BUILD_VERSION=1-NixOS"
-        platform.kernelTarget
-      ] ++ optional isModular "modules";
+      KBUILD_BUILD_TIMESTAMP=0;
+      KBUILD_BUILD_VERSION="1-NixOS";
+      buildFlags = [ platform.kernelTarget ] ++ optional isModular "modules";
 
       installFlags = [
         "INSTALLKERNEL=${installkernel}"
