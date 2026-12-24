From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/samba-wsdd: point discovery option to services.wsdd-discovery
Date: Thu, 24 Dec 2026 17:54:02 +0000
Message-ID: <606983.patch.4dd45e0c3afb@nixpkgs.nixlore.dev>
In-Reply-To: <606983@nixpkgs.nixlore.dev>
References: <606983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606983/commits/4dd45e0c3afbb6426a4cc4483d38c18bd543bd78
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/samba-wsdd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba-wsdd.nix b/nixos/modules/services/network-filesystems/samba-wsdd.nix
index 22c4f503109f..40650c1a790d 100644
--- a/nixos/modules/services/network-filesystems/samba-wsdd.nix
+++ b/nixos/modules/services/network-filesystems/samba-wsdd.nix
@@ -54,7 +54,12 @@ in
       discovery = lib.mkOption {
         type = lib.types.bool;
         default = false;
-        description = "Enable discovery operation mode.";
+        description = ''
+          Enable discovery operation mode.
+
+          Its Unix socket is only accessible to root, so normal users cannot query it.
+          To serve discovered hosts to them, use [services.wsdd-discovery](#opt-services.wsdd-discovery.enable) instead.
+        '';
       };
       listen = lib.mkOption {
         type = lib.types.str;
