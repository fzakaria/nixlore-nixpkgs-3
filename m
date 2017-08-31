From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZnapZend doesn't start
Date: Thu, 31 Aug 2017 19:44:42 +0000
Message-ID: <27471.c326401123@nixpkgs.nixlore.dev>
In-Reply-To: <27471@nixpkgs.nixlore.dev>
References: <27471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27471#issuecomment-326401123
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden It seems you made a mistake cherry-picking the fix.

PR [#25802](https://github.com/NixOS/nixpkgs/pull/25802/files) configures the service with `wantedBy` but your [cherry-pick](https://github.com/johnramsden/nixpkgs/commit/e5c4b3f792a9b065ca16fc768fa35b19967387a6) does not contain that line:

```diff
diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index 35c0308c9d..a980ac1b3b 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -18,6 +18,7 @@ in
     systemd.services = {
       "znapzend" = {
         description = "ZnapZend - ZFS Backup System";
+        wantedBy    = [ "zfs.target" ];
         after       = [ "zfs.target" ];
 
         path = with pkgs; [ zfs mbuffer openssh ];
@@ -28,6 +29,5 @@ in
         };
       };
     };
-
   };
 }
```
