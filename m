From: "Ding Xiang Fei" <6884440+dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] include `/etc/{passwd,group,nsswitch.conf}` into resources (#6)
Date: Wed, 09 Jan 2019 06:49:51 +0000
Message-ID: <53690.patch.c1aaf4a2385b@nixpkgs.nixlore.dev>
In-Reply-To: <53690@nixpkgs.nixlore.dev>
References: <53690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53690/commits/c1aaf4a2385be1793ea8f39d2372bcae27fa3d3f
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../docker-image-resource/default.nix         | 13 ++++++++
 .../assets/resources/git-resource/default.nix | 30 +++++++++++++------
 .../registry-image-resource/default.nix       | 13 ++++++++
 3 files changed, 47 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
index bfa9d24ced41..2a48052de2b0 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
@@ -80,6 +80,19 @@ let
         "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
         "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
       ];
+      extraCommands = ''
+        chmod +w etc
+
+        cat >etc/passwd <<EOF
+        root:x:0:0::/root:/bin/sh
+        EOF
+        cat >etc/group <<EOF
+        root:x:0:
+        EOF
+        cat >etc/nsswitch.conf <<EOF
+        hosts: files dns
+        EOF
+      '';
     };
 
   dir =
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
index 0e065c195876..b878a0a196b7 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
@@ -21,7 +21,7 @@ let
     paths = with pkgs; [
       bashInteractive
       cacert
-      coreutils
+      busybox
       docker
       gawk
       git
@@ -39,14 +39,6 @@ let
     postBuild = ''
       mkdir -p $out/root $out/opt/resource
       cp -a ${src}/assets/. $out/opt/resource/
-
-      cat >$out/etc/gitconfig <<EOF
-      [user]
-        email = git@localhost
-        name = git
-      [http]
-        sslcainfo = ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
-      EOF
     '';
   };
 
@@ -60,6 +52,26 @@ let
         "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
         "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
       ];
+      extraCommands = ''
+        chmod +w etc
+
+        cat >etc/gitconfig <<EOF
+        [user]
+          email = git@localhost
+          name = git
+        [http]
+          sslcainfo = ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
+        EOF
+        cat >etc/passwd <<EOF
+        root:x:0:0::/root:/bin/sh
+        EOF
+        cat >etc/group <<EOF
+        root:x:0:
+        EOF
+        cat >etc/nsswitch.conf <<EOF
+        hosts: files dns
+        EOF
+      '';
     };
 
   dir =
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
index 4ae081563609..dd3ed1d0f9de 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
@@ -41,6 +41,19 @@ let
         "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
         "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
       ];
+      extraCommands = ''
+        chmod +w etc
+
+        cat >etc/passwd <<EOF
+        root:x:0:0::/root:/bin/sh
+        EOF
+        cat >etc/group <<EOF
+        root:x:0:
+        EOF
+        cat >etc/nsswitch.conf <<EOF
+        hosts: files dns
+        EOF
+      '';
     };
 
   dir =
