From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nfsd: initialize mountd state files before startup
Date: Sun, 27 Dec 2026 06:02:55 +0000
Message-ID: <607935.patch.efa0573b33fa@nixpkgs.nixlore.dev>
In-Reply-To: <607935@nixpkgs.nixlore.dev>
References: <607935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607935/commits/efa0573b33faf81be8808facfe5b978a23d854b5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems these files would normally be created as part of the package install

https://git.linux-nfs.org/cgit/steved/nfs-utils.git/tree/Makefile.am?h=nfs-utils-3-2-1

Co-authored-by: ooonea <35407790+ooonea@users.noreply.github.com>
---
 nixos/modules/services/network-filesystems/nfsd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
index c371def20205..59d2fa207099 100644
--- a/nixos/modules/services/network-filesystems/nfsd.nix
+++ b/nixos/modules/services/network-filesystems/nfsd.nix
@@ -159,7 +159,10 @@ in
       restartTriggers = [ exports ];
       serviceConfig.StateDirectory = [ "nfs" ];
 
-      preStart = lib.optionalString cfg.createMountPoints ''
+      preStart = ''
+        touch $STATE_DIRECTORY/etab $STATE_DIRECTORY/rmtab
+      ''
+      + lib.optionalString cfg.createMountPoints ''
         # create export directories:
         # skip comments, take first col which may either be a quoted
         # "foo bar" or just foo (-> man export)
