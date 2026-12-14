From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/kbfs: migrate from fuse2 to fuse3
Date: Mon, 14 Dec 2026 00:04:57 +0000
Message-ID: <602129.patch.cbc4f4b2729e@nixpkgs.nixlore.dev>
In-Reply-To: <602129@nixpkgs.nixlore.dev>
References: <602129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602129/commits/cbc4f4b2729e1485b7a75dd25f8e9708c6b01540
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrate the kbfs _module_ to fusermount3.

https://github.com/NixOS/nixpkgs/issues/526161 removed fuse2, causing
kbfs to fail to mount

Also explicitly enable fuse, which was recently made disabled-by-default
in https://github.com/NixOS/nixpkgs/commit/ef352e5401b276b155a93cba39e6a02ac2d7ebfc

Assisted-by: Antigravity (Gemini 4 Carbon)
---
 nixos/modules/services/network-filesystems/kbfs.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index c0501ae01eb1..cdab34f779dc 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -80,16 +80,18 @@ in
             ];
             ExecStartPre = [
               "${pkgs.coreutils}/bin/mkdir -p \"${cfg.mountPoint}\""
-              "-${wrapperDir}/fusermount -uz \"${cfg.mountPoint}\""
+              "-${wrapperDir}/fusermount3 -uz \"${cfg.mountPoint}\""
             ];
             ExecStart = "${pkgs.kbfs}/bin/kbfsfuse ${toString cfg.extraFlags} \"${cfg.mountPoint}\"";
-            ExecStop = "${wrapperDir}/fusermount -uz \"${cfg.mountPoint}\"";
+            ExecStop = "${wrapperDir}/fusermount3 -uz \"${cfg.mountPoint}\"";
             Restart = "on-failure";
             PrivateTmp = true;
           };
           wantedBy = [ "default.target" ];
         };
 
+        programs.fuse.enable = true;
+
         services.keybase.enable = true;
 
         environment.systemPackages = [ pkgs.kbfs ];
