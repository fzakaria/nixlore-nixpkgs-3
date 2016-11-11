From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added an option to set default systemd.exec config
Date: Fri, 11 Nov 2016 04:02:01 +0000
Message-ID: <20335.patch.b31d8ca3f067@nixpkgs.nixlore.dev>
In-Reply-To: <20335@nixpkgs.nixlore.dev>
References: <20335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20335/commits/b31d8ca3f0672a300de049bd6f5cd5b1b48d735b
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index d1f3f923e5e3..c58b504a5bbb 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -325,6 +325,7 @@ let
             X-RestartIfChanged=false
           '' else ""}
           ${optionalString (!def.stopIfChanged) "X-StopIfChanged=false"}
+          ${attrsToSection cfg.defaultExecConfig}
           ${attrsToSection def.serviceConfig}
         '';
     };
@@ -334,6 +335,7 @@ let
       text = commonUnitText def +
         ''
           [Socket]
+          ${attrsToSection cfg.defaultExecConfig}
           ${attrsToSection def.socketConfig}
           ${concatStringsSep "\n" (map (s: "ListenStream=${s}") def.listenStreams)}
         '';
@@ -362,6 +364,7 @@ let
       text = commonUnitText def +
         ''
           [Mount]
+          ${attrsToSection cfg.defaultExecConfig}
           ${attrsToSection def.mountConfig}
         '';
     };
@@ -509,6 +512,15 @@ in
         available options.
       '';
     };
+    
+    systemd.defaultExecConfig = mkOption {
+      default = {};
+      type = types.attrs;
+      example = {NoNewPrivileges = true;};
+      description = ''Default configuration options for services, sockets, 
+        mount points, and swap devices.
+      '';
+    };
 
     services.journald.console = mkOption {
       default = "";
