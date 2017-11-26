From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pulseaudio: configure openal to use pulseaudio if pulseaudio is enabled
Date: Sun, 26 Nov 2017 15:51:40 +0000
Message-ID: <32078.patch.c0b83dfdfef1@nixpkgs.nixlore.dev>
In-Reply-To: <32078@nixpkgs.nixlore.dev>
References: <32078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32078/commits/c0b83dfdfef1c68edbe71a6616e52c80ed47b443
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 84dc5c8ccd89..5827c3385fa5 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -219,6 +219,9 @@ in {
 
         { target = "pulse/daemon.conf";
           source = writeText "daemon.conf" (lib.generators.toKeyValue {} cfg.daemon.config); }
+
+        { target = "openal/alsoft.conf";
+          source = writeText "alsoft.conf" "drivers=pulse"; }
       ];
 
       # Allow PulseAudio to get realtime priority using rtkit.
