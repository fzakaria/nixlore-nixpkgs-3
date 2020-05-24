From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/clight: add type description to the `settings` option
Date: Sun, 24 May 2020 22:36:28 +0000
Message-ID: <88828.patch.2ebb848238e9@nixpkgs.nixlore.dev>
In-Reply-To: <88828@nixpkgs.nixlore.dev>
References: <88828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88828/commits/2ebb848238e9be58b878445cbbbaa8c6f100a16c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/clight.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
index 4daf6d8d9db7..4ad18de3053c 100644
--- a/nixos/modules/services/x11/clight.nix
+++ b/nixos/modules/services/x11/clight.nix
@@ -49,11 +49,26 @@ in {
     };
 
     settings = let
-      validConfigTypes = with types; either int (either str (either bool float));
+      oneOrMore  = type: with types; either type (listOf type);
+      validConfigTypes = with types; oneOf [int str bool float]
+        // { description = "setting type (integer, string, bool or floating point)"; };
+      configType = with types; attrsOf (nullOr (oneOrMore validConfigTypes))
+        // { description = ''
+              clight.conf configuration type. The format consists of an
+              attribute set of settings. Each setting can be either `null`,
+              one value or a list of values. The allowed values are integers,
+              strings, booleans or floating points.
+             '';
+           };
     in mkOption {
-      type = with types; attrsOf (nullOr (either validConfigTypes (listOf validConfigTypes)));
+      type = configType;
       default = {};
-      example = { captures = 20; gamma_long_transition = true; ac_capture_timeouts = [ 120 300 60 ]; };
+      example = literalExample ''
+        { captures = 20;
+          gamma_long_transition = true;
+          ac_capture_timeouts = [ 120 300 60 ];
+        };
+      '';
       description = ''
         Additional configuration to extend clight.conf. See
         <link xlink:href="https://github.com/FedeDP/Clight/blob/master/Extra/clight.conf"/> for a
