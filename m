From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] buildFHSEnv: create /etc/profile with writeText
Date: Fri, 18 Dec 2015 08:21:59 +0000
Message-ID: <11804.patch.f2f7d1e94119@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/f2f7d1e941192fe489c3c3b3bd90a709924c4f60
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should avoid accidential expansion of variables, i.e. in
"export PATH=/some/path:$PATH"
$PATH would have been expanded in the environment builder!

(cherry picked from commit da38314be64fe75979964ed245f7d598c517de93)
---
 pkgs/build-support/build-fhs-chrootenv/env.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/build-fhs-chrootenv/env.nix b/pkgs/build-support/build-fhs-chrootenv/env.nix
index 3acb0c8e6b7d..a245778bf386 100644
--- a/pkgs/build-support/build-fhs-chrootenv/env.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/env.nix
@@ -52,6 +52,14 @@ let
       gnutar gzip bzip2 xz glibcLocales
     ];
 
+  etcProfile = nixpkgs.writeText "profile" ''
+    export PS1='${name}-chrootenv:\u@\h:\w\$ '
+    export LOCALE_ARCHIVE='/usr/lib${if isMultiBuild then "64" else ""}/locale/locale-archive'
+    export LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:/lib:/lib64
+    export PATH='/usr/bin:/usr/sbin'
+    ${profile}
+  '';
+
   # Compose /etc for the chroot environment
   etcPkg = nixpkgs.stdenv.mkDerivation {
     name         = "${name}-chrootenv-etc";
@@ -60,13 +68,7 @@ let
       cd $out/etc
 
       # environment variables
-      cat >> profile <<EOF
-      export PS1='${name}-chrootenv:\u@\h:\w\$ '
-      export LOCALE_ARCHIVE='/usr/lib${if isMultiBuild then "64" else ""}/locale/locale-archive'
-      export LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib:/lib:/lib64
-      export PATH='/usr/bin:/usr/sbin'
-      ${profile}
-      EOF
+      ln -s ${etcProfile} profile
 
       # compatibility with NixOS
       ln -s /host-etc/static static
