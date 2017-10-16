From: "Dan Haraj" <dan@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singularity-tools: Only copy into /bin what is specified in contents
Date: Mon, 16 Oct 2017 18:46:12 +0000
Message-ID: <30479.patch.9cf47fb1c8d1@nixpkgs.nixlore.dev>
In-Reply-To: <30479@nixpkgs.nixlore.dev>
References: <30479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30479/commits/9cf47fb1c8d1d50b602edc61088f61c915f0fefb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 3c27b9fc1ad9..859e1461c7c7 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -74,7 +74,10 @@ rec {
             mkdir -p bin nix/store
             for f in $(cat $layerClosure) ; do
               cp -ar $f ./$f
-              for f in $f/bin/* ; do
+            done
+
+            for c in ${toString contents} ; do
+              for f in $c/bin/* ; do
                 if [ ! -e bin/$(basename $f) ] ; then
                   ln -s $f bin/
                 fi
