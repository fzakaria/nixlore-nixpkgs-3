From: "lostdj" <lostdj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bittorrentsync: fix storage_path.
Date: Fri, 19 Sep 2014 14:19:48 +0000
Message-ID: <4168.patch.f02d4ec9ed39@nixpkgs.nixlore.dev>
In-Reply-To: <4168@nixpkgs.nixlore.dev>
References: <4168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4168/commits/f02d4ec9ed39694e04aa52937a9f73e217aff7f8
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this path is a symlink, btsync won't be able to read it if it's not ending with "/".
---
 nixos/modules/services/networking/btsync.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/btsync.nix b/nixos/modules/services/networking/btsync.nix
index 5d0e17c293e3..7ddc9e1045e4 100644
--- a/nixos/modules/services/networking/btsync.nix
+++ b/nixos/modules/services/networking/btsync.nix
@@ -57,7 +57,7 @@ let
     ''
       {
         "device_name":     "${cfg.deviceName}",
-        "storage_path":    "/var/lib/btsync",
+        "storage_path":    "/var/lib/btsync/",
         "listening_port":  ${toString cfg.listeningPort},
         "use_gui":         false,
 
