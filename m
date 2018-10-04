From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:16:59 +0000
Message-ID: <47856.patch.bdf5b211a6cc@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/bdf5b211a6cc5459df4dccd99f9f494f284a547b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-2-init.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 49764b75a557..62cc6c91bb4b 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -85,7 +85,7 @@ install -m 0755 -d /var/{log,lib,db} /nix/var /etc/nixos/ \
 
 
 # Miscellaneous boot time cleanup.
-rm -rf /var/run /var/lock
+rm -rf /run /var/lock
 rm -f /etc/{group,passwd,shadow}.lock
 
 
@@ -93,9 +93,9 @@ rm -f /etc/{group,passwd,shadow}.lock
 rm -rf /nix/var/nix/gcroots/tmp /nix/var/nix/temproots
 
 
-# For backwards compatibility, symlink /var/run to /run, and /var/lock
+# For backwards compatibility, symlink /run to /run, and /var/lock
 # to /run/lock.
-ln -s /run /var/run
+ln -s /run /run
 ln -s /run/lock /var/lock
 
 
