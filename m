From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:16:58 +0000
Message-ID: <47856.patch.cefef9927d1c@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/cefef9927d1ce1fc0425c6e509443584a1c378ca
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/xpra.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
index b46ede550c16..aab9f9ab5ece 100644
--- a/nixos/modules/services/x11/display-managers/xpra.nix
+++ b/nixos/modules/services/x11/display-managers/xpra.nix
@@ -224,7 +224,7 @@ in
 
       execCmd = ''
         ${optionalString (cfg.pulseaudio)
-          "export PULSE_COOKIE=/var/run/pulse/.config/pulse/cookie"}
+          "export PULSE_COOKIE=/run/pulse/.config/pulse/cookie"}
         exec ${pkgs.xpra}/bin/xpra start \
           --daemon=off \
           --log-dir=/var/log \
@@ -236,7 +236,7 @@ in
           --mdns=no \
           --pulseaudio=no \
           ${optionalString (cfg.pulseaudio) "--sound-source=pulse"} \
-          --socket-dirs=/var/run/xpra \
+          --socket-dirs=/run/xpra \
           --xvfb="xpra_Xdummy ${concatStringsSep " " dmcfg.xserverArgs}" \
           ${optionalString (cfg.bindTcp != null) "--bind-tcp=${cfg.bindTcp}"} \
           --auth=${cfg.auth} \
