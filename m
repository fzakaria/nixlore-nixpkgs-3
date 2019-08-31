From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kresd: support DNS-over-HTTPS
Date: Sat, 31 Aug 2019 13:58:36 +0000
Message-ID: <67829.patch.2c4a9529bb70@nixpkgs.nixlore.dev>
In-Reply-To: <67829@nixpkgs.nixlore.dev>
References: <67829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67829/commits/2c4a9529bb7049348318a2d12e37e15144770226
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kresd.nix | 25 ++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index fc516c01230a..a1f2e237b6ce 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -55,6 +55,16 @@ in
         For detailed syntax see ListenStream in man systemd.socket.
       '';
     };
+    listenDoH = mkOption {
+      type = with types; listOf str;
+      default = [];
+      example = [ "198.51.100.1:444353" "[2001:db8::1]:44353" "44353" ];
+      description = ''
+        Addresses on which kresd should provide DNS over HTTP (see RFC 8484).
+        For detailed syntax see ListenStream in man systemd.socket.
+      '';
+    };
+
     # TODO: perhaps options for more common stuff like cache size or forwarding
   };
 
@@ -99,6 +109,18 @@ in
       };
     };
 
+    systemd.sockets.kresd-doh = mkIf (cfg.listenDoH != []) rec {
+      wantedBy = [ "sockets.target" ];
+      before = wantedBy;
+      partOf = [ "kresd.socket" ];
+      listenStreams = cfg.listenDoH;
+      socketConfig = {
+        FileDescriptorName = "doh";
+        FreeBind = true;
+        Service = "kresd.service";
+      };
+    };
+
     systemd.sockets.kresd-control = rec {
       wantedBy = [ "sockets.target" ];
       before = wantedBy;
@@ -122,7 +144,8 @@ in
         WorkingDirectory = cfg.cacheDir;
         Restart = "on-failure";
         Sockets = [ "kresd.socket" "kresd-control.socket" ]
-          ++ optional (cfg.listenTLS != []) "kresd-tls.socket";
+          ++ optional (cfg.listenTLS != []) "kresd-tls.socket"
+          ++ optional (cfg.listenDoH != []) "kresd-doh.socket";
       };
 
       # Trust anchor goes from dns-root-data by default.
