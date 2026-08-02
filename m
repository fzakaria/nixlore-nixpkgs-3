From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/aria2: add package option
Date: Sun, 02 Aug 2026 12:18:08 +0000
Message-ID: <548401.patch.1bd3de6a4e72@nixpkgs.nixlore.dev>
In-Reply-To: <548401@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401/commits/1bd3de6a4e723ad59351eec30e8c423fef3fc595
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows the use of alternative packages such as aria2-next.
---
 nixos/modules/services/networking/aria2.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 23f69cd7e050..6bf2e083a64b 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -66,6 +66,9 @@ in
           accessible to users in the `aria2` group.
         '';
       };
+      package = lib.mkPackageOption pkgs "aria2" {
+        example = "aria2-next";
+      };
       openPorts = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -218,7 +221,7 @@ in
 
       serviceConfig = {
         Restart = "on-abort";
-        ExecStart = "${pkgs.aria2}/bin/aria2c --conf-path=${cfg.settings.conf-path}";
+        ExecStart = "${lib.getExe cfg.package} --conf-path=${cfg.settings.conf-path}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         User = "aria2";
         Group = "aria2";
