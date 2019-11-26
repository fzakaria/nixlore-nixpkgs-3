From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: https://cache.nixos.org/ -> https://cache.nixos.org
Date: Tue, 26 Nov 2019 15:30:23 +0000
Message-ID: <74271.patch.6bcfd6854d1a@nixpkgs.nixlore.dev>
In-Reply-To: <74271@nixpkgs.nixlore.dev>
References: <74271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74271/commits/6bcfd6854d1a4ae88ba4c1344716be485d63ea5f
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                                            | 2 +-
 nixos/doc/manual/administration/network-problems.xml | 2 +-
 nixos/modules/installer/tools/nixos-rebuild.sh       | 4 ++--
 nixos/modules/programs/captive-browser.nix           | 2 +-
 nixos/modules/services/misc/nix-daemon.nix           | 4 ++--
 5 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/README.md b/README.md
index 15ef4048d900..93e5a32c69b5 100644
--- a/README.md
+++ b/README.md
@@ -49,7 +49,7 @@ system, [Hydra](https://hydra.nixos.org/).
 * [Tests for the NixOS 19.09 release](https://hydra.nixos.org/job/nixos/release-19.09/tested#tabs-constituents)
 
 Artifacts successfully built with Hydra are published to cache at
-https://cache.nixos.org/. When successful build and test criteria are
+<https://cache.nixos.org>. When successful build and test criteria are
 met, the Nixpkgs expressions are distributed via [Nix
 channels](https://nixos.org/nix/manual/#sec-channels).
 
diff --git a/nixos/doc/manual/administration/network-problems.xml b/nixos/doc/manual/administration/network-problems.xml
index 570f58358845..da924b303606 100644
--- a/nixos/doc/manual/administration/network-problems.xml
+++ b/nixos/doc/manual/administration/network-problems.xml
@@ -11,7 +11,7 @@
   whenever a command like <command>nixos-rebuild</command> needs a path in the
   Nix store, Nix will try to download that path from the Internet rather than
   build it from source. The default binary cache is
-  <uri>https://cache.nixos.org/</uri>. If this cache is unreachable, Nix
+  <uri>https://cache.nixos.org</uri>. If this cache is unreachable, Nix
   operations may take a long time due to HTTP connection timeouts. You can
   disable the use of the binary cache by adding <option>--option
   use-binary-caches false</option>, e.g.
diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
index c53dc1000c4a..7e809eba3212 100644
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -303,7 +303,7 @@ if [ -n "$buildNix" ]; then
                 nixStorePath="$(prebuiltNix "$(uname -m)")"
             fi
             if ! nix-store -r $nixStorePath --add-root $tmpDir/nix --indirect \
-                --option extra-binary-caches https://cache.nixos.org/; then
+                --option extra-binary-caches https://cache.nixos.org; then
                 echo "warning: don't know how to get latest Nix" >&2
             fi
             # Older version of nix-store -r don't support --add-root.
@@ -312,7 +312,7 @@ if [ -n "$buildNix" ]; then
                 remoteNixStorePath="$(prebuiltNix "$(buildHostCmd uname -m)")"
                 remoteNix="$remoteNixStorePath/bin"
                 if ! buildHostCmd nix-store -r $remoteNixStorePath \
-                  --option extra-binary-caches https://cache.nixos.org/ >/dev/null; then
+                  --option extra-binary-caches https://cache.nixos.org >/dev/null; then
                     remoteNix=
                     echo "warning: don't know how to get latest Nix" >&2
                 fi
diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 55d474e5c9db..fdd60e165af8 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -34,7 +34,7 @@ in
                                          ''--no-first-run''
                                          ''--new-window''
                                          ''--incognito''
-                                         ''http://cache.nixos.org/''
+                                         ''http://cache.nixos.org''
                                        ];
         description = ''
           The shell (/bin/sh) command executed once the proxy starts.
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index dcec4d4fc6cd..db8bf73650ed 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -268,7 +268,7 @@ in
           List of binary cache URLs used to obtain pre-built binaries
           of Nix packages.
 
-          By default https://cache.nixos.org/ is added,
+          By default https://cache.nixos.org is added,
           to override it use <literal>lib.mkForce []</literal>.
         '';
       };
@@ -380,7 +380,7 @@ in
   config = {
 
     nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
-    nix.binaryCaches = [ "https://cache.nixos.org/" ];
+    nix.binaryCaches = [ "https://cache.nixos.org" ];
 
     environment.etc."nix/nix.conf".source = nixConf;
 
