From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add 'host' input parameter to nixos modules and nixpkgs
Date: Sat, 21 Feb 2015 13:20:35 +0000
Message-ID: <6497.patch.d74d92b783fb@nixpkgs.nixlore.dev>
In-Reply-To: <6497@nixpkgs.nixlore.dev>
References: <6497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6497/commits/d74d92b783fb989624194b22a5b2dbfa2391bdaa
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a 'host' input parameter in parallel to the 'system' input parameter.
The 'host' parameter is needed to indicate whether a system is build for
a bare metal machine, or for the Xen hypervisor, for KVM, as a container,
or, e.g., as a Virtual Box image.
The nixos modules and nixpkgs should use 'host' parameter, e.g., to adjust
boot parameters or to automatically integrate host specific packages.
Also, e.g., the option "boot.isContainer" could/should be ported to the
more general 'host' parameter.

The values used so far are:
bare metal: host = null;
Xen:        host = "xen";
KVM:        host = "kvm";

Proposed values are:
Nspawn:     host = "nspawn"
LXC:        host = "lxc";
XenServer:  host = "xenserver";
docker:     host = "docker";
Virtual Box:host = "virtual_box";
---
 nixos/lib/eval-config.nix       | 14 ++++++++------
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 08adcf3a0078..7399ef2c8c11 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -9,9 +9,10 @@
 , modules
 , check ? true
 , prefix ? []
+, host ? null
 }:
 
-let extraArgs_ = extraArgs; pkgs_ = pkgs; system_ = system;
+let extraArgs_ = extraArgs; pkgs_ = pkgs; system_ = system; host_ = host;
     extraModules = let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
                    in if e == "" then [] else [(import (builtins.toPath e))];
 in rec {
@@ -33,9 +34,9 @@ in rec {
   # the 64-bit package anyway. However, it would be cleaner to respect
   # nixpkgs.config here.
   extraArgs = extraArgs_ // {
-    inherit pkgs modules baseModules;
+    inherit pkgs modules baseModules host;
     modulesPath = ../modules;
-    pkgs_i686 = import ./nixpkgs.nix { system = "i686-linux"; config.allowUnfree = true; };
+    pkgs_i686 = import ./nixpkgs.nix { system = "i686-linux"; host = host; config.allowUnfree = true; };
     utils = import ./utils.nix pkgs;
   };
 
@@ -55,17 +56,18 @@ in rec {
     else import ./nixpkgs.nix (
       let
         system = if nixpkgsOptions.system != "" then nixpkgsOptions.system else system_;
+        host = if nixpkgsOptions.host != "" then nixpkgsOptions.host else host_;
         nixpkgsOptions = (import ./eval-config.nix {
-          inherit system extraArgs modules prefix;
+          inherit system extraArgs modules prefix host;
           # For efficiency, leave out most NixOS modules; they don't
           # define nixpkgs.config, so it's pointless to evaluate them.
           baseModules = [ ../modules/misc/nixpkgs.nix ../modules/config/no-x-libs.nix ];
-          pkgs = import ./nixpkgs.nix { system = system_; config = {}; };
+          pkgs = import ./nixpkgs.nix { system = system_; host = host_; config = {}; };
           check = false;
         }).config.nixpkgs;
       in
       {
-        inherit system;
+        inherit system host;
         inherit (nixpkgsOptions) config;
       });
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d4973563d7c..7befd84069f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29,6 +29,8 @@
 
 , crossSystem ? null
 , platform ? null
+
+, host ? null
 }:
 
 
