From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pulseaudio: also configure for libao
Date: Sun, 26 Nov 2017 15:51:41 +0000
Message-ID: <32078.patch.44e1be94b625@nixpkgs.nixlore.dev>
In-Reply-To: <32078@nixpkgs.nixlore.dev>
References: <32078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32078/commits/44e1be94b625c79080f720f6738f2f6be21a30ad
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 5827c3385fa5..c99716b9f3c8 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -222,6 +222,9 @@ in {
 
         { target = "openal/alsoft.conf";
           source = writeText "alsoft.conf" "drivers=pulse"; }
+
+        { target = "libao.conf";
+          source = writeText "libao.conf" "default_driver=pulse"; }
       ];
 
       # Allow PulseAudio to get realtime priority using rtkit.
