From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pulseaudio module: set cookie env variable if running in systen wide mode
Date: Sun, 04 Dec 2016 21:33:45 +0000
Message-ID: <20904.patch.c5607ceec549@nixpkgs.nixlore.dev>
In-Reply-To: <20904@nixpkgs.nixlore.dev>
References: <20904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20904/commits/c5607ceec5495ed77b5dcd566d6732881a153fe8
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 06ce52004202..91daef5a19da 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -280,6 +280,8 @@ in {
           RestartSec = "500ms";
         };
       };
+
+      environment.variables.PULSE_COOKIE = "${stateDir}/.config/pulse/cookie";
     })
   ];
 
