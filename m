From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sane-config: Prevent find warnings by moving maxdepth argument first.
Date: Sun, 23 Aug 2015 12:01:21 +0000
Message-ID: <9404.patch.bb81ba7ef662@nixpkgs.nixlore.dev>
In-Reply-To: <9404@nixpkgs.nixlore.dev>
References: <9404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9404/commits/bb81ba7ef662da75566c5642d709c624b245f03c
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/config.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
index 26f1eddbed69..4b8c7a4fe921 100644
--- a/pkgs/applications/graphics/sane/config.nix
+++ b/pkgs/applications/graphics/sane/config.nix
@@ -5,13 +5,13 @@
 with stdenv.lib;
 let installSanePath = path: ''
       if test -e "${path}/lib/sane"; then
-        find "${path}/lib/sane" -not -type d -maxdepth 1 | while read backend; do
+        find "${path}/lib/sane" -maxdepth 1 -not -type d | while read backend; do
           ln -s $backend $out/lib/sane/$(basename $backend)
         done
       fi
 
       if test -e "${path}/etc/sane.d"; then
-        find "${path}/etc/sane.d" -not -type d -maxdepth 1 | while read conf; do
+        find "${path}/etc/sane.d" -maxdepth 1 -not -type d | while read conf; do
           if test $(basename $conf) = "dll.conf"; then
             cat $conf >> $out/etc/sane.d/dll.conf
           else
@@ -21,7 +21,7 @@ let installSanePath = path: ''
       fi
 
       if test -e "${path}/etc/sane.d/dll.d"; then
-        find "${path}/etc/sane.d/dll.d" -not -type d -maxdepth 1 | while read conf; do
+        find "${path}/etc/sane.d/dll.d" -maxdepth 1 -not -type d | while read conf; do
           ln -s $conf $out/etc/sane.d/dll.d/$(basename $conf)
         done
       fi
