From: "Scott R. Parish" <srparish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: mkdir /run/user/0
Date: Sat, 16 Apr 2016 04:55:42 +0000
Message-ID: <14759.patch.b488ec6742cf@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759/commits/b488ec6742cfee5b9a491f4a66205eaebd015b56
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this running 'nixos-install' can error out with:

  error: getting status of ‘/run/user’: No such file or directory
---
 nixos/modules/installer/tools/nixos-install.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index c23d7e5b509d..257497ecabe7 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -85,6 +85,7 @@ mount --rbind /proc $mountPoint/proc
 mount --rbind /sys $mountPoint/sys
 mount --rbind / $mountPoint/tmp/root
 mount -t tmpfs -o "mode=0755" none $mountPoint/run
+mkdir -p $mountPoint/run/user/0
 mount -t tmpfs -o "mode=0755" none $mountPoint/var/setuid-wrappers
 rm -rf $mountPoint/var/run
 ln -s /run $mountPoint/var/run
