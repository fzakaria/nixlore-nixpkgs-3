From: "butterflya" <rtdvrs+butterflya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use a more recent nix/cleanup
Date: Sat, 11 Mar 2017 16:51:35 +0000
Message-ID: <23760.patch.45369eb61778@nixpkgs.nixlore.dev>
In-Reply-To: <23760@nixpkgs.nixlore.dev>
References: <23760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23760/commits/45369eb617787db5774cffb14c04bb153534fd4a
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/docker/Dockerfile | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/docker/Dockerfile b/maintainers/docker/Dockerfile
index f02a9d653fd5..10891b140641 100644
--- a/maintainers/docker/Dockerfile
+++ b/maintainers/docker/Dockerfile
@@ -1,9 +1,9 @@
 FROM busybox
 
-RUN dir=`mktemp -d` && trap 'rm -rf "$dir"' EXIT && \
-    wget -O- https://nixos.org/releases/nix/nix-1.7/nix-1.7-x86_64-linux.tar.bz2  | bzcat | tar x -C $dir && \
+RUN dir=$(mktemp -d) && trap 'rm -rf "$dir"' EXIT && \
+    wget -O- https://nixos.org/releases/nix/nix-1.11/nix-1.11-x86_64-linux.tar.bz2  | bzcat | tar x -C "$dir" && \
     mkdir -m 0755 /nix && USER=root sh $dir/*/install && \
-    echo ". /root/.nix-profile/etc/profile.d/nix.sh" >> /etc/profile
+    echo '. /root/.nix-profile/etc/profile.d/nix.sh' >> /etc/profile
 
 ADD . /root/nix/nixpkgs
 ONBUILD ENV NIX_PATH nixpkgs=/root/nix/nixpkgs:nixos=/root/nix/nixpkgs/nixos
