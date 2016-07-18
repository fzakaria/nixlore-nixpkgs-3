From: "Jiri Marsicek" <jiri.marsicek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio module: add extraClientConf option
Date: Mon, 18 Jul 2016 22:19:48 +0000
Message-ID: <17087.patch.7d0990b594ef@nixpkgs.nixlore.dev>
In-Reply-To: <17087@nixpkgs.nixlore.dev>
References: <17087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17087/commits/7d0990b594efe04d651fb4dd1881bf8dcd4826b9
X-GitHub-Login: j1r1k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 6984e85603f6..7acf050a9a40 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -27,6 +27,7 @@ let
   clientConf = writeText "client.conf" ''
     autospawn=${if nonSystemWide then "yes" else "no"}
     ${optionalString nonSystemWide "daemon-binary=${cfg.package.out}/bin/pulseaudio"}
+    ${cfg.extraClientConf}
   '';
 
   # Write an /etc/asound.conf that causes all ALSA applications to
@@ -96,6 +97,14 @@ in {
         '';
       };
 
+      extraClientConf = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          Extra configuration appended to pulse/client.conf file.
+        '';
+      };
+
       package = mkOption {
         type = types.package;
         default = pulseaudioLight;
