From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-modules: Autoconvert some buildGoPackages to buildGoModules
Date: Wed, 29 Apr 2020 02:35:37 +0000
Message-ID: <86282.patch.8b80514d60a8@nixpkgs.nixlore.dev>
In-Reply-To: <86282@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282/commits/8b80514d60a86952bcbc52b16d3b440cd87778f7
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cointop/default.nix           |  7 +++----
 pkgs/applications/misc/overmind/default.nix          |  7 +++----
 pkgs/applications/networking/brig/default.nix        |  7 +++----
 .../networking/cluster/docker-machine/kvm.nix        |  8 +++-----
 .../networking/cluster/docker-machine/xhyve.nix      | 10 +++-------
 .../networking/cluster/kubecfg/default.nix           |  7 +++----
 .../networking/cluster/kubeless/default.nix          |  7 +++----
 .../networking/cluster/terraform-docs/default.nix    |  7 +++----
 .../cluster/terraform-providers/ansible/default.nix  |  8 +++-----
 .../cluster/terraform-providers/libvirt/default.nix  |  7 +++----
 .../networking/cluster/terraform/default.nix         |  8 +++-----
 .../applications/networking/cluster/tilt/default.nix |  7 +++----
 pkgs/applications/networking/dnscontrol/default.nix  |  7 +++----
 .../instant-messengers/slack-term/default.nix        |  7 +++----
 pkgs/applications/networking/sync/rclone/default.nix |  7 +++----
 .../git-and-tools/git-codereview/default.nix         |  7 +++----
 .../version-management/git-and-tools/hub/default.nix |  8 +++-----
 pkgs/applications/version-management/git-lfs/1.nix   |  7 +++----
 .../version-management/git-lfs/default.nix           | 10 +++-------
 .../version-management/gitea/default.nix             |  9 +++------
 .../virtualization/docker-slim/default.nix           |  9 +++------
 .../virtualization/docker/distribution.nix           |  7 +++----
 pkgs/applications/virtualization/umoci/default.nix   |  7 +++----
 pkgs/development/tools/analysis/tfsec/default.nix    |  7 +++----
 pkgs/development/tools/buildkit/default.nix          |  8 +++-----
 pkgs/development/tools/buildpack/default.nix         |  7 +++----
 pkgs/development/tools/check/default.nix             |  8 +++-----
 .../buildkite-agent/default.nix                      |  7 +++----
 .../buildkite-agent/generic.nix                      |  9 +++------
 pkgs/development/tools/delve/default.nix             |  7 +++----
 pkgs/development/tools/doctl/default.nix             | 11 +++--------
 pkgs/development/tools/gox/default.nix               |  7 +++----
 pkgs/development/tools/lazygit/default.nix           |  7 +++----
 pkgs/development/tools/misc/elfinfo/default.nix      |  7 +++----
 .../development/tools/misc/terraform-lsp/default.nix |  7 +++----
 pkgs/development/tools/open-policy-agent/default.nix |  8 +++-----
 pkgs/development/tools/packer/default.nix            |  7 +++----
 pkgs/development/tools/statik/default.nix            |  8 +++-----
 pkgs/servers/demoit/default.nix                      |  7 +++----
 pkgs/servers/dex/default.nix                         |  7 +++----
 pkgs/servers/mattermost/default.nix                  |  8 +++-----
 pkgs/servers/mattermost/matterircd.nix               |  7 +++----
 pkgs/servers/miniflux/default.nix                    |  8 +++-----
 pkgs/servers/monitoring/cadvisor/default.nix         |  7 +++----
 pkgs/servers/monitoring/grafana/default.nix          |  8 +++-----
 pkgs/servers/monitoring/loki/default.nix             |  7 +++----
 .../monitoring/prometheus/aws-s3-exporter.nix        |  8 +++-----
 .../monitoring/prometheus/blackbox-exporter.nix      |  7 +++----
 .../servers/monitoring/prometheus/nginx-exporter.nix |  7 +++----
 pkgs/servers/monitoring/prometheus/node-exporter.nix |  9 +++------
 pkgs/servers/monitoring/prometheus/snmp-exporter.nix |  7 +++----
 .../monitoring/prometheus/statsd-exporter.nix        |  7 +++----
 pkgs/servers/nats-server/default.nix                 |  7 +++----
 pkgs/servers/nats-streaming-server/default.nix       |  7 +++----
 pkgs/servers/nginx-sso/default.nix                   |  7 +++----
 pkgs/servers/nosql/victoriametrics/default.nix       |  7 +++----
 pkgs/servers/serf/default.nix                        |  7 +++----
 pkgs/tools/X11/grobi/default.nix                     |  7 +++----
 pkgs/tools/admin/boulder/default.nix                 |  7 +++----
 pkgs/tools/admin/pebble/default.nix                  |  7 +++----
 pkgs/tools/backup/restic/default.nix                 |  7 +++----
 pkgs/tools/backup/restic/rest-server.nix             |  8 +++-----
 pkgs/tools/graphics/wallutils/default.nix            |  7 +++----
 pkgs/tools/misc/direnv/default.nix                   |  8 +++-----
 pkgs/tools/misc/lazydocker/default.nix               |  7 +++----
 pkgs/tools/misc/mongodb-tools/default.nix            |  8 +++-----
 pkgs/tools/misc/noti/default.nix                     |  8 +++-----
 pkgs/tools/networking/dd-agent/datadog-agent.nix     | 12 +++---------
 .../networking/dd-agent/datadog-process-agent.nix    |  8 +++-----
 pkgs/tools/networking/dnscrypt-proxy2/default.nix    |  7 +++----
 pkgs/tools/package-management/gx/go/default.nix      |  9 +++------
 pkgs/tools/package-management/nixops/nixops-dns.nix  |  8 +++-----
 pkgs/tools/security/aws-okta/default.nix             |  8 +++-----
 pkgs/tools/security/keybase/kbfs.nix                 |  7 +++----
 pkgs/tools/security/vault/default.nix                |  7 +++----
 pkgs/tools/security/verifpal/default.nix             | 10 +++-------
 pkgs/tools/system/goreman/default.nix                |  8 +++-----
 pkgs/tools/system/systemd-journal2gelf/default.nix   |  7 +++----
 pkgs/tools/text/vale/default.nix                     |  7 +++----
 pkgs/tools/text/xurls/default.nix                    |  7 +++----
 pkgs/tools/virtualization/govc/default.nix           |  7 +++----
 81 files changed, 243 insertions(+), 372 deletions(-)

diff --git a/pkgs/applications/misc/cointop/default.nix b/pkgs/applications/misc/cointop/default.nix
index ef897d2ea598..fc913f48df04 100644
--- a/pkgs/applications/misc/cointop/default.nix
+++ b/pkgs/applications/misc/cointop/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "cointop";
   version = "1.4.4";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "12yi1lmyd5y4cgcjclkczf93jj7wd6k8aqnhq21dd1mx65l77swv";
   };
 
-  goPackagePath = "github.com/miguelmota/cointop";
 
   meta = with lib; {
     description = "The fastest and most interactive terminal based UI application for tracking cryptocurrencies";
@@ -26,4 +25,4 @@ buildGoPackage rec {
     maintainers = [ maintainers.marsam ];
     license = licenses.asl20;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/misc/overmind/default.nix b/pkgs/applications/misc/overmind/default.nix
index 29dc6f54e6c2..e327d1729a00 100644
--- a/pkgs/applications/misc/overmind/default.nix
+++ b/pkgs/applications/misc/overmind/default.nix
@@ -1,9 +1,8 @@
-{ lib, buildGoPackage, fetchFromGitHub, tmux, which, makeWrapper }:
+{ lib, buildGoModule, fetchFromGitHub, tmux, which, makeWrapper }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "overmind";
   version = "2.0.3";
-  goPackagePath = "github.com/DarthSim/overmind";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -24,4 +23,4 @@ buildGoPackage rec {
     license = with licenses; [ mit ];
     maintainers = [ maintainers.adisbladis ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/brig/default.nix b/pkgs/applications/networking/brig/default.nix
index 66329b64eace..8e89623dfcfb 100644
--- a/pkgs/applications/networking/brig/default.nix
+++ b/pkgs/applications/networking/brig/default.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "brig";
   version = "0.4.1";
   rev = "v${version}";
 
-  goPackagePath = "github.com/sahib/brig";
   subPackages = ["."];
 
   src = fetchFromGitHub {
@@ -22,4 +21,4 @@ buildGoPackage rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ offline ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/docker-machine/kvm.nix b/pkgs/applications/networking/cluster/docker-machine/kvm.nix
index 9352ba69da88..866ea26a130d 100644
--- a/pkgs/applications/networking/cluster/docker-machine/kvm.nix
+++ b/pkgs/applications/networking/cluster/docker-machine/kvm.nix
@@ -1,12 +1,10 @@
 # This file was generated by go2nix.
-{ stdenv, buildGoPackage, fetchFromGitHub, libvirt, pkgconfig }:
+{ stdenv, buildGoModule, fetchFromGitHub, libvirt, pkgconfig }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "docker-machine-kvm";
   version = "0.10.0";
 
-  goPackagePath = "github.com/dhiltgen/docker-machine-kvm";
-  goDeps = ./kvm-deps.nix;
 
   src = fetchFromGitHub {
     rev    = "v${version}";
@@ -25,4 +23,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ offline ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/docker-machine/xhyve.nix b/pkgs/applications/networking/cluster/docker-machine/xhyve.nix
index 8c63a70b6d6e..2c523a24e0a5 100644
--- a/pkgs/applications/networking/cluster/docker-machine/xhyve.nix
+++ b/pkgs/applications/networking/cluster/docker-machine/xhyve.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, fetchpatch, pkgconfig, cctools, Hypervisor, vmnet }:
+{ stdenv, buildGoModule, fetchFromGitHub, fetchpatch, pkgconfig, cctools, Hypervisor, vmnet }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "docker-machine-xhyve";
   version = "0.4.0";
 
-  goPackagePath = "github.com/zchee/docker-machine-driver-xhyve";
 
   # https://github.com/machine-drivers/docker-machine-driver-xhyve/pull/225
   patches = fetchpatch {
@@ -13,9 +12,6 @@ buildGoPackage rec {
   };
 
   preBuild = ''
-    make -C go/src/${goPackagePath} CC=${stdenv.cc}/bin/cc LIBTOOL=${cctools}/bin/libtool GIT_CMD=: lib9p
-    export CGO_CFLAGS=-I$(pwd)/go/src/${goPackagePath}/vendor/github.com/jceel/lib9p
-    export CGO_LDFLAGS=$(pwd)/go/src/${goPackagePath}/vendor/build/lib9p/lib9p.a
   '';
   buildFlags = "--tags lib9p";
 
@@ -36,4 +32,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ periklis ];
     platforms = platforms.darwin;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
index bf4ec9492157..7e2d837e49ee 100644
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ b/pkgs/applications/networking/cluster/kubecfg/default.nix
@@ -1,8 +1,8 @@
-{ lib, buildGoPackage, fetchFromGitHub, ... }:
+{ lib, buildGoModule, fetchFromGitHub, ... }:
 
 let version = "0.13.1"; in
 
-buildGoPackage {
+buildGoModule {
   pname = "kubecfg";
   inherit version;
 
@@ -13,7 +13,6 @@ buildGoPackage {
     sha256 = "0x2mg13p8r1sgqr1bbzh57kfymb8z392y43djgks2agc7rjnd45f";
   };
 
-  goPackagePath = "github.com/bitnami/kubecfg";
 
   meta = {
     description = "A tool for managing Kubernetes resources as code";
@@ -22,4 +21,4 @@ buildGoPackage {
     maintainers = with lib.maintainers; [ benley ];
     platforms = lib.platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/kubeless/default.nix b/pkgs/applications/networking/cluster/kubeless/default.nix
index 48540bffb536..c856f7f964e1 100644
--- a/pkgs/applications/networking/cluster/kubeless/default.nix
+++ b/pkgs/applications/networking/cluster/kubeless/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "kubeless";
   version = "1.0.4";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1f5w6kn9rsaxx9nf6kzyjkzm3s9ycy1c8h78hb61v4x915xd3040";
   };
 
-  goPackagePath = "github.com/kubeless/kubeless";
 
   subPackages = [ "cmd/kubeless" ];
 
@@ -26,4 +25,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/terraform-docs/default.nix b/pkgs/applications/networking/cluster/terraform-docs/default.nix
index a5b6e7d2f5e7..d08ccc955402 100644
--- a/pkgs/applications/networking/cluster/terraform-docs/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-docs/default.nix
@@ -1,9 +1,8 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
-buildGoPackage rec {
+{ lib, buildGoModule, fetchFromGitHub }:
+buildGoModule rec {
   pname = "terraform-docs";
   version = "0.9.1";
 
-  goPackagePath = "github.com/segmentio/${pname}";
 
   src = fetchFromGitHub {
     owner  = "segmentio";
@@ -22,4 +21,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ zimbatm ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/terraform-providers/ansible/default.nix b/pkgs/applications/networking/cluster/terraform-providers/ansible/default.nix
index bb634a78e23c..b090976d6973 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/ansible/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/ansible/default.nix
@@ -1,10 +1,8 @@
-{ stdenv, fetchFromGitHub, buildGoPackage }:
-buildGoPackage rec {
+{ stdenv, fetchFromGitHub, buildGoModule }:
+buildGoModule rec {
   pname = "terraform-provider-ansible";
   version = "1.0.3";
 
-  goPackagePath = "github.com/nbering/terraform-provider-ansible";
-  goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
     owner = "nbering";
@@ -23,4 +21,4 @@ buildGoPackage rec {
     license = licenses.mpl20;
     maintainers = with maintainers; [ uskudnik ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
index daffb5930903..71d18f0cdc9f 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, libvirt, pkgconfig, makeWrapper, cdrtools }:
+{ stdenv, buildGoModule, fetchFromGitHub, libvirt, pkgconfig, makeWrapper, cdrtools }:
 
 # USAGE:
 # install the following package globally or in nix-shell:
@@ -17,11 +17,10 @@
 # pick an example from (i.e ubuntu):
 # https://github.com/dmacvicar/terraform-provider-libvirt/tree/master/examples
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "terraform-provider-libvirt";
   version = "0.6.1";
 
-  goPackagePath = "github.com/dmacvicar/terraform-provider-libvirt";
 
   src = fetchFromGitHub {
     owner = "dmacvicar";
@@ -49,4 +48,4 @@ buildGoPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ mic92 ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index ec9f02fe9e2f..01b23a4f4f8a 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -1,15 +1,13 @@
-{ stdenv, lib, buildEnv, buildGoPackage, fetchFromGitHub, makeWrapper, coreutils
+{ stdenv, lib, buildEnv, buildGoModule, fetchFromGitHub, makeWrapper, coreutils
 , runCommand, writeText, terraform-providers, fetchpatch }:
 
 let
-  goPackagePath = "github.com/hashicorp/terraform";
 
   generic = { version, sha256, ... }@attrs:
     let attrs' = builtins.removeAttrs attrs [ "version" "sha256" ];
-    in buildGoPackage ({
+    in buildGoModule ({
       name = "terraform-${version}";
 
-      inherit goPackagePath;
 
       src = fetchFromGitHub {
         owner = "hashicorp";
@@ -150,4 +148,4 @@ in rec {
       '';
   in test;
 
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 13f2c3d9bd9e..c7a489492f22 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "tilt";
   /* Do not use "dev" as a version. If you do, Tilt will consider itself
      running in development environment and try to serve assets from the
@@ -14,7 +14,6 @@ buildGoPackage rec {
     sha256 = "035czgr0rn6gcv24vnlr35n9yvy0fwq4spdzsc76gfxckcbcmzz0";
   };
 
-  goPackagePath = "github.com/windmilleng/tilt";
 
   subPackages = [ "cmd/tilt" ];
 
@@ -26,4 +25,4 @@ buildGoPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ anton-dessiatov ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/dnscontrol/default.nix b/pkgs/applications/networking/dnscontrol/default.nix
index e8500872d52c..a1b0259e6d66 100644
--- a/pkgs/applications/networking/dnscontrol/default.nix
+++ b/pkgs/applications/networking/dnscontrol/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, fetchFromGitHub, buildGoPackage}:
+{ stdenv, fetchFromGitHub, buildGoModule}:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "dnscontrol";
   version = "3.0.0";
 
-  goPackagePath = "github.com/StackExchange/dnscontrol";
 
   src = fetchFromGitHub {
     owner = "StackExchange";
@@ -21,4 +20,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ mmahut ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/instant-messengers/slack-term/default.nix b/pkgs/applications/networking/instant-messengers/slack-term/default.nix
index c862c253c00a..1aa717ac19c0 100644
--- a/pkgs/applications/networking/instant-messengers/slack-term/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack-term/default.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   # https://github.com/erroneousboat/slack-term
   pname = "slack-term";
   version = "0.5.0";
 
-  goPackagePath = "github.com/erroneousboat/slack-term";
 
   src = fetchFromGitHub {
     owner = "erroneousboat";
@@ -20,4 +19,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ dtzWill ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
index 2fde398b2f5f..16215e98b526 100644
--- a/pkgs/applications/networking/sync/rclone/default.nix
+++ b/pkgs/applications/networking/sync/rclone/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, buildPackages, installShellFiles }:
+{ stdenv, buildGoModule, fetchFromGitHub, buildPackages, installShellFiles }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "rclone";
   version = "1.51.0";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0z4kaq6wnj5dgl52g7f86phxlvnk5pbpda7prgh3hahpyhxj0z7d";
   };
 
-  goPackagePath = "github.com/rclone/rclone";
 
   subPackages = [ "." ];
 
@@ -41,4 +40,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ danielfullmer ];
     platforms = platforms.all;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix b/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix
index 902814078485..1d06376eed09 100644
--- a/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-codereview/default.nix
@@ -1,9 +1,8 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage {
+buildGoModule {
   pname = "git-codereview";
   version = "2020-01-15";
-  goPackagePath = "golang.org/x/review";
 
   src = fetchFromGitHub {
     owner = "golang";
@@ -18,4 +17,4 @@ buildGoPackage {
     license = licenses.bsd3;
     maintainers = [ maintainers.edef ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
index 22ffd442fdc9..d874dcd5c32a 100644
--- a/pkgs/applications/version-management/git-and-tools/hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hub/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, groff, installShellFiles, utillinux }:
+{ stdenv, buildGoModule, fetchFromGitHub, groff, installShellFiles, utillinux }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "hub";
   version = "2.14.2";
 
-  goPackagePath = "github.com/github/hub";
 
   # Only needed to build the man-pages
   excludedPackages = [ "github.com/github/hub/md2roff-bin" ];
@@ -23,7 +22,6 @@ buildGoPackage rec {
   '';
 
   postInstall = ''
-    cd go/src/${goPackagePath}
     installShellCompletion --zsh --name _hub etc/hub.zsh_completion
     installShellCompletion --bash --name hub etc/hub.bash_completion.sh
     installShellCompletion --fish --name hub.fish etc/hub.fish_completion
@@ -40,4 +38,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ globin ];
     platforms = with platforms; unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/version-management/git-lfs/1.nix b/pkgs/applications/version-management/git-lfs/1.nix
index 5b2a9906a4f8..f8cb8b3ac089 100644
--- a/pkgs/applications/version-management/git-lfs/1.nix
+++ b/pkgs/applications/version-management/git-lfs/1.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "git-lfs";
   version = "1.5.6";
   rev = "0d02fb7d9a1c599bbf8c55e146e2845a908e04e0";
 
-  goPackagePath = "github.com/git-lfs/git-lfs";
 
   src = fetchFromGitHub {
     inherit rev;
@@ -28,4 +27,4 @@ buildGoPackage rec {
     license     = [ licenses.mit ];
     maintainers = [ maintainers.twey ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index 80f236559f9e..fb984946507a 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, ronn, installShellFiles }:
+{ stdenv, buildGoModule, fetchFromGitHub, ronn, installShellFiles }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "git-lfs";
   version = "2.11.0";
 
@@ -11,20 +11,16 @@ buildGoPackage rec {
     sha256 = "05qd96bn2cl7gn5qarbcv6scdpj28qiwdfzalamqk5jjiidpmng5";
   };
 
-  goPackagePath = "github.com/git-lfs/git-lfs";
 
   nativeBuildInputs = [ ronn installShellFiles ];
 
-  buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/config.Vendor=${version} -X ${goPackagePath}/config.GitCommit=${src.rev}" ];
 
   subPackages = [ "." ];
 
   postBuild = ''
-    make -C go/src/${goPackagePath} man
   '';
 
   postInstall = ''
-    installManPage go/src/${goPackagePath}/man/*.{1,5}
   '';
 
   meta = with stdenv.lib; {
@@ -33,4 +29,4 @@ buildGoPackage rec {
     license     = [ licenses.mit ];
     maintainers = [ maintainers.twey maintainers.marsam ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index 34a3d804707e..1a5c575967bc 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchurl, makeWrapper
+{ stdenv, buildGoModule, fetchurl, makeWrapper
 , git, bash, gzip, openssh, pam
 , fetchpatch
 , sqliteSupport ? true
@@ -7,7 +7,7 @@
 
 with stdenv.lib;
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "gitea";
   version = "1.11.5";
 
@@ -55,15 +55,12 @@ buildGoPackage rec {
 
   postInstall = ''
     mkdir $data
-    cp -R ./go/src/${goPackagePath}/{public,templates,options} $data
     mkdir -p $out
-    cp -R ./go/src/${goPackagePath}/options/locale $out/locale
 
     wrapProgram $out/bin/gitea \
       --prefix PATH : ${makeBinPath [ bash git gzip openssh ]}
   '';
 
-  goPackagePath = "code.gitea.io/gitea";
 
   meta = {
     description = "Git with a cup of tea";
@@ -71,4 +68,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ disassembler kolaente ma27 ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/virtualization/docker-slim/default.nix b/pkgs/applications/virtualization/docker-slim/default.nix
index 996d52bacab2..d17a3e84871a 100644
--- a/pkgs/applications/virtualization/docker-slim/default.nix
+++ b/pkgs/applications/virtualization/docker-slim/default.nix
@@ -1,14 +1,13 @@
 { stdenv
-, buildGoPackage
+, buildGoModule
 , fetchFromGitHub
 , makeWrapper
 }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "docker-slim";
   version = "1.29.0";
 
-  goPackagePath = "github.com/docker-slim/docker-slim";
 
   src = fetchFromGitHub {
     owner = "docker-slim";
@@ -25,8 +24,6 @@ buildGoPackage rec {
 
   buildFlagsArray = [
     ''-ldflags=
-        -s -w -X ${goPackagePath}/pkg/version.appVersionTag=${version}
-              -X ${goPackagePath}/pkg/version.appVersionRev=${src.rev}
     ''
   ];
 
@@ -47,4 +44,4 @@ buildGoPackage rec {
     #     system.CallReturnValue
     badPlatforms = [ "aarch64-linux" ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/virtualization/docker/distribution.nix b/pkgs/applications/virtualization/docker/distribution.nix
index a408d20f3ba0..7f2b41cebf95 100644
--- a/pkgs/applications/virtualization/docker/distribution.nix
+++ b/pkgs/applications/virtualization/docker/distribution.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "distribution";
   version = "2.7.1";
   rev = "v${version}";
 
-  goPackagePath = "github.com/docker/distribution";
 
   src = fetchFromGitHub {
     owner = "docker";
@@ -20,4 +19,4 @@ buildGoPackage rec {
     maintainers = [ maintainers.globin ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/virtualization/umoci/default.nix b/pkgs/applications/virtualization/umoci/default.nix
index f07bb0fc164e..9baa7f8a4fd8 100644
--- a/pkgs/applications/virtualization/umoci/default.nix
+++ b/pkgs/applications/virtualization/umoci/default.nix
@@ -1,6 +1,6 @@
-{ lib, fetchFromGitHub, buildGoPackage }:
+{ lib, fetchFromGitHub, buildGoModule }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "umoci";
   version = "0.4.5";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1gzj4nnys73wajdwjn5jsskvnhzh8s2vmyl76ax8drpvw19bd5g3";
   };
 
-  goPackagePath = "github.com/openSUSE/umoci";
 
   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
 
@@ -22,4 +21,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ zokrezyl ];
     platforms = platforms.linux;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/analysis/tfsec/default.nix b/pkgs/development/tools/analysis/tfsec/default.nix
index 49009570e57b..34e52374b1c3 100644
--- a/pkgs/development/tools/analysis/tfsec/default.nix
+++ b/pkgs/development/tools/analysis/tfsec/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "tfsec";
   version = "0.19.0";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1ddyvkv0949p0b6m1rwai5r87mca5xwyjwsjq7gbyqz9h10bv7nf";
   };
 
-  goPackagePath = "github.com/liamg/tfsec";
 
   meta = with lib; {
     homepage = "https://github.com/liamg/tfsec";
@@ -19,4 +18,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = [ maintainers.marsam ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/buildkit/default.nix b/pkgs/development/tools/buildkit/default.nix
index 2626ae719420..6593ed330f6c 100644
--- a/pkgs/development/tools/buildkit/default.nix
+++ b/pkgs/development/tools/buildkit/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, fetchFromGitHub, buildGoPackage }:
+{ stdenv, fetchFromGitHub, buildGoModule }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "buildkit";
   version = "0.7.1";
 
-  goPackagePath = "github.com/moby/buildkit";
   subPackages = [ "cmd/buildctl" ] ++ stdenv.lib.optionals stdenv.isLinux [ "cmd/buildkitd" ];
 
   src = fetchFromGitHub {
@@ -14,7 +13,6 @@ buildGoPackage rec {
     sha256 = "048h69ffgmpir2ix9ldi6zrzlwxa5yz3idg5ajspz2dihmzmnwws";
   };
 
-  buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/version.Version=${version}" ];
 
   meta = with stdenv.lib; {
     description = "Concurrent, cache-efficient, and Dockerfile-agnostic builder toolkit";
@@ -22,4 +20,4 @@ buildGoPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ vdemeester marsam ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/buildpack/default.nix b/pkgs/development/tools/buildpack/default.nix
index c3eace891743..39b1b734ee4f 100644
--- a/pkgs/development/tools/buildpack/default.nix
+++ b/pkgs/development/tools/buildpack/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "pack";
   version = "0.7.0";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0glfxrw3x35m4nmhr9xwlc14y5g9zni85rcrcn3dvkvgh4m6ipaj";
   };
 
-  goPackagePath = "github.com/buildpacks/pack";
 
   subPackages = [ "cmd/pack" ];
 
@@ -24,4 +23,4 @@ buildGoPackage rec {
     license = licenses.asl20;
     maintainers = [ maintainers.marsam ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/check/default.nix b/pkgs/development/tools/check/default.nix
index 107b8b58024a..1fc202524082 100644
--- a/pkgs/development/tools/check/default.nix
+++ b/pkgs/development/tools/check/default.nix
@@ -1,14 +1,13 @@
-{ buildGoPackage
+{ buildGoModule
 , lib
 , fetchFromGitLab
 }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "check-unstable";
   version = "2018-09-12";
   rev = "88db195993f8e991ad402754accd0635490769f9";
 
-  goPackagePath = "gitlab.com/opennota/check";
 
   src = fetchFromGitLab {
     inherit rev;
@@ -18,7 +17,6 @@ buildGoPackage rec {
     sha256 = "1983xmdkgpqda4qz8ashc6xv1zg5jl4zly3w566grxc5sfxpgf0i";
   };
 
-  goDeps = ./deps.nix;
 
   meta = with lib; {
     description = "A set of utilities for checking Go sources.";
@@ -27,4 +25,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ kalbasit ];
     platforms = platforms.linux ++ platforms.darwin;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
index ceaa704b565c..36237fa9f794 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-agent/default.nix
@@ -1,10 +1,9 @@
-{ fetchFromGitHub, stdenv, buildGoPackage,
+{ fetchFromGitHub, stdenv, buildGoModule,
   makeWrapper, coreutils, git, openssh, bash, gnused, gnugrep }:
-buildGoPackage rec {
+buildGoModule rec {
   name = "buildkite-agent-${version}";
   version = "3.17.0";
 
-  goPackagePath = "github.com/buildkite/agent";
 
   src = fetchFromGitHub {
     owner = "buildkite";
@@ -45,4 +44,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ pawelpacana zimbatm rvl ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix b/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix
index 391782014561..abfe2f94d2d9 100644
--- a/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix
+++ b/pkgs/development/tools/continuous-integration/buildkite-agent/generic.nix
@@ -1,14 +1,12 @@
-{ stdenv, buildGoPackage, makeWrapper, coreutils, git, openssh, bash, gnused, gnugrep
+{ stdenv, buildGoModule, makeWrapper, coreutils, git, openssh, bash, gnused, gnugrep
 , src, version, hasBootstrapScript, postPatch ? ""
 , ... }:
 let
-  goPackagePath = "github.com/buildkite/agent";
 in
-buildGoPackage {
+buildGoModule {
   pname = "buildkite-agent";
   inherit version;
 
-  inherit goPackagePath src postPatch;
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -16,7 +14,6 @@ buildGoPackage {
     ${stdenv.lib.optionalString hasBootstrapScript ''
     # Install bootstrap.sh
     mkdir -p $out/libexec/buildkite-agent
-    cp $NIX_BUILD_TOP/go/src/${goPackagePath}/templates/bootstrap.sh $out/libexec/buildkite-agent
     sed -e "s|#!/bin/bash|#!${bash}/bin/bash|g" -i $out/libexec/buildkite-agent/bootstrap.sh
     ''}
 
@@ -43,4 +40,4 @@ buildGoPackage {
     maintainers = with maintainers; [ pawelpacana zimbatm rvl ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index 33eda13b6044..f592f6b5372a 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "delve";
   version = "1.2.0";
 
-  goPackagePath = "github.com/go-delve/delve";
   excludedPackages = "\\(_fixtures\\|scripts\\|service/test\\)";
 
   src = fetchFromGitHub {
@@ -21,4 +20,4 @@ buildGoPackage rec {
     license = licenses.mit;
     platforms = [ "x86_64-linux" ] ++ platforms.darwin;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
index f9c555555364..c970476ef786 100644
--- a/pkgs/development/tools/doctl/default.nix
+++ b/pkgs/development/tools/doctl/default.nix
@@ -1,19 +1,14 @@
-{ lib, buildGoPackage, fetchFromGitHub, installShellFiles }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "doctl";
   version = "1.40.0";
 
-  goPackagePath = "github.com/digitalocean/doctl";
 
   subPackages = [ "cmd/doctl" ];
 
   buildFlagsArray = ''
     -ldflags=
-    -X ${goPackagePath}.Major=${lib.versions.major version}
-    -X ${goPackagePath}.Minor=${lib.versions.minor version}
-    -X ${goPackagePath}.Patch=${lib.versions.patch version}
-    -X ${goPackagePath}.Label=release
   '';
 
   nativeBuildInputs = [ installShellFiles ];
@@ -40,4 +35,4 @@ buildGoPackage rec {
     platforms = platforms.all;
     maintainers = [ maintainers.siddharthist ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/gox/default.nix b/pkgs/development/tools/gox/default.nix
index 7c800df0a6ba..c4375db64712 100644
--- a/pkgs/development/tools/gox/default.nix
+++ b/pkgs/development/tools/gox/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "gox";
   version = "1.0.1";
 
-  goPackagePath = "github.com/mitchellh/gox";
 
   src = fetchFromGitHub {
     owner = "mitchellh";
@@ -19,4 +18,4 @@ buildGoPackage rec {
     platforms = platforms.all;
     license = licenses.mpl20;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
index 4b99cfb10e0d..37b39b284f8f 100644
--- a/pkgs/development/tools/lazygit/default.nix
+++ b/pkgs/development/tools/lazygit/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "lazygit";
   version = "0.18";
 
-  goPackagePath = "github.com/jesseduffield/lazygit";
 
   subPackages = [ "." ];
 
@@ -21,4 +20,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fpletz equirosa filalex77 ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/misc/elfinfo/default.nix b/pkgs/development/tools/misc/elfinfo/default.nix
index bd8a9fecee67..5ea38891146f 100644
--- a/pkgs/development/tools/misc/elfinfo/default.nix
+++ b/pkgs/development/tools/misc/elfinfo/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "elfinfo";
   version = "1.0.1";
 
-  goPackagePath = "github.com/xyproto/elfinfo";
   src = fetchFromGitHub {
     rev = version;
     owner = "xyproto";
@@ -18,4 +17,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ dtzWill ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/misc/terraform-lsp/default.nix b/pkgs/development/tools/misc/terraform-lsp/default.nix
index 9a661f276772..1e292be4976d 100644
--- a/pkgs/development/tools/misc/terraform-lsp/default.nix
+++ b/pkgs/development/tools/misc/terraform-lsp/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "terraform-lsp";
   version = "0.0.10";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1j69j1pkd0q6bds1c6pcaars5hl3hk93q2p31mymkzmy640k8zfn";
   };
 
-  goPackagePath = "github.com/juliosueiras/terraform-lsp";
 
   buildFlagsArray = [ "-ldflags=-s -w -X main.Version=${version} -X main.GitCommit=${src.rev}" ];
 
@@ -21,4 +20,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = [ maintainers.marsam ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
index d1ecdd1efd96..63ff505fc5e4 100644
--- a/pkgs/development/tools/open-policy-agent/default.nix
+++ b/pkgs/development/tools/open-policy-agent/default.nix
@@ -1,17 +1,15 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "open-policy-agent";
   version = "0.15.0";
 
-  goPackagePath = "github.com/open-policy-agent/opa";
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa";
     rev = "v${version}";
     sha256 = "0i9735v73a7wfq02p4hsy61g7d7bip6zmb8bnsiz2ma84g2g533w";
   };
-  goDeps = ./deps.nix;
 
   meta = with lib; {
     description = "General-purpose policy engine";
@@ -20,4 +18,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ lewo ];
     platforms = platforms.all;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
index 32ac95cff6a4..e4a59347af0e 100644
--- a/pkgs/development/tools/packer/default.nix
+++ b/pkgs/development/tools/packer/default.nix
@@ -1,9 +1,8 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
-buildGoPackage rec {
+{ stdenv, buildGoModule, fetchFromGitHub }:
+buildGoModule rec {
   pname = "packer";
   version = "1.5.6";
 
-  goPackagePath = "github.com/hashicorp/packer";
 
   subPackages = [ "." ];
 
@@ -21,4 +20,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ cstrahan zimbatm ];
     platforms   = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/development/tools/statik/default.nix b/pkgs/development/tools/statik/default.nix
index e26431b26875..847deb75cdf2 100644
--- a/pkgs/development/tools/statik/default.nix
+++ b/pkgs/development/tools/statik/default.nix
@@ -1,10 +1,8 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage {
+buildGoModule {
   pname = "statik";
   version = "unstable-2019-07-31";
-  goPackagePath = "github.com/rakyll/statik";
-  goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
     owner = "rakyll";
@@ -22,4 +20,4 @@ buildGoPackage {
     maintainers = with maintainers; [ chiiruno ];
     platforms = platforms.all;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/demoit/default.nix b/pkgs/servers/demoit/default.nix
index 514b6873a1a8..6eaacc91503f 100644
--- a/pkgs/servers/demoit/default.nix
+++ b/pkgs/servers/demoit/default.nix
@@ -1,12 +1,11 @@
 { stdenv
-, buildGoPackage
+, buildGoModule
 , fetchFromGitHub
 }:
 
-buildGoPackage {
+buildGoModule {
   pname = "demoit";
   version = "unstable-2019-05-10";
-  goPackagePath = "github.com/dgageot/demoit";
 
   src = fetchFromGitHub {
     owner = "dgageot";
@@ -21,4 +20,4 @@ buildGoPackage {
     license = licenses.asl20;
     maintainers = [ maintainers.freezeboy ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/dex/default.nix b/pkgs/servers/dex/default.nix
index 09a3cd877ab9..8432223a9726 100644
--- a/pkgs/servers/dex/default.nix
+++ b/pkgs/servers/dex/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "dex";
   version = "2.17.0";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1z94svpiwrs64m83gpfnniv0ac1fnmvywvl05f20ind1wlf8bvwn";
   };
 
-  goPackagePath = "github.com/dexidp/dex";
 
   subPackages = [
     "cmd/dex"
@@ -33,4 +32,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ benley ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
index 6327921aaac8..839bf87f7ca5 100644
--- a/pkgs/servers/mattermost/default.nix
+++ b/pkgs/servers/mattermost/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, fetchurl, fetchFromGitHub, buildGoPackage, buildEnv }:
+{ stdenv, fetchurl, fetchFromGitHub, buildGoModule, buildEnv }:
 
 let
   version = "5.15.0";
 
-  mattermost-server = buildGoPackage rec {
+  mattermost-server = buildGoModule rec {
     pname = "mattermost-server";
     inherit version;
 
@@ -14,11 +14,9 @@ let
       sha256 = "1bh53h0bmpc1qmnbpsmwkfrvj66z18m7b1xg7pqikid57ssqxjx9";
     };
 
-    goPackagePath = "github.com/mattermost/mattermost-server";
 
     buildFlagsArray = ''
       -ldflags=
-        -X ${goPackagePath}/model.BuildNumber=nixpkgs-${version}
     '';
 
   };
@@ -55,4 +53,4 @@ in
       maintainers = with maintainers; [ fpletz ryantm ];
       platforms = platforms.unix;
     };
-  }
+  }
\ No newline at end of file
diff --git a/pkgs/servers/mattermost/matterircd.nix b/pkgs/servers/mattermost/matterircd.nix
index bb6d1584a670..9370a323c773 100644
--- a/pkgs/servers/mattermost/matterircd.nix
+++ b/pkgs/servers/mattermost/matterircd.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "matterircd";
   version = "0.18.2";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0g57g91v7208yynf758k9v73jdhz4fbc1v23p97rzrl97aq0rd5r";
   };
 
-  goPackagePath = "github.com/42wim/matterircd";
 
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
@@ -20,4 +19,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ fpletz ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index 43c412509701..ee96fd77108e 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "miniflux";
   version = "2.0.19";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "121qy1af1qbc09c3yfwhpk6r3hwmh3jg6gjx8ygfv3hfrss9yfll";
   };
 
-  goPackagePath = "miniflux.app";
 
   doCheck = true;
 
@@ -29,5 +28,4 @@ buildGoPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ rvolosatovs benpye ];
   };
-}
-
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/cadvisor/default.nix b/pkgs/servers/monitoring/cadvisor/default.nix
index 426dd2ad2a23..d52496f1bd2b 100644
--- a/pkgs/servers/monitoring/cadvisor/default.nix
+++ b/pkgs/servers/monitoring/cadvisor/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "cadvisor";
   version = "0.36.0";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "12hk2l82i7hawzbvj6imcfwn6v8pcfv0dbjfn259yi4b0jrlx6l8";
   };
 
-  goPackagePath = "github.com/google/cadvisor";
 
   subPackages = [ "." ];
 
@@ -24,4 +23,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ offline ];
     platforms = platforms.linux;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 7fdd9c70d9a8..8ffbeabd5ff2 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -1,10 +1,9 @@
-{ lib, buildGoPackage, fetchurl, fetchFromGitHub, phantomJsSupport ? false, phantomjs2 ? null }:
+{ lib, buildGoModule, fetchurl, fetchFromGitHub, phantomJsSupport ? false, phantomjs2 ? null }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "grafana";
   version = "6.7.3";
 
-  goPackagePath = "github.com/grafana/grafana";
 
   excludedPackages = [ "release_publisher" ];
 
@@ -25,7 +24,6 @@ buildGoPackage rec {
       --replace 'var version = "5.0.0"'  'var version = "${version}"'
   '';
 
-  preBuild = "export GOPATH=$GOPATH:$NIX_BUILD_TOP/go/src/${goPackagePath}/Godeps/_workspace";
 
   postInstall = ''
     tar -xvf $srcStatic
@@ -42,4 +40,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ offline fpletz willibutz globin ma27 Frostman ];
     platforms = platforms.linux;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
index e8804702f0dd..2026dd5e8559 100644
--- a/pkgs/servers/monitoring/loki/default.nix
+++ b/pkgs/servers/monitoring/loki/default.nix
@@ -1,9 +1,8 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, makeWrapper, systemd }:
+{ stdenv, buildGoModule, fetchFromGitHub, makeWrapper, systemd }:
 
-buildGoPackage rec {
+buildGoModule rec {
   version = "1.4.0";
   pname = "grafana-loki";
-  goPackagePath = "github.com/grafana/loki";
 
   doCheck = true;
 
@@ -35,4 +34,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ willibutz globin mmahut ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix b/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
index 21c469694c83..607b3eacc572 100644
--- a/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/aws-s3-exporter.nix
@@ -1,12 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "aws-s3-exporter";
   version = "0.3.0";
 
-  goPackagePath = "github.com/ribbybibby/s3_exporter";
 
-  goDeps = ./aws-s3-exporter_deps.nix;
 
   src = fetchFromGitHub {
     owner = "ribbybibby";
@@ -24,4 +22,4 @@ buildGoPackage rec {
     maintainers = [ maintainers.mmahut ];
     platforms = platforms.all;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix b/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
index b44ebd35e9a7..0fe639c7dce9 100644
--- a/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/blackbox-exporter.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "blackbox_exporter";
   version = "0.16.0";
   rev = version;
 
-  goPackagePath = "github.com/prometheus/blackbox_exporter";
 
   src = fetchFromGitHub {
     rev = "v${version}";
@@ -24,4 +23,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ globin fpletz willibutz ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/prometheus/nginx-exporter.nix b/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
index 70f39418198e..50f69f257e6e 100644
--- a/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "nginx_exporter";
   version = "0.6.0";
 
-  goPackagePath = "github.com/nginxinc/nginx-prometheus-exporter";
 
   buildFlagsArray = [
     "-ldflags=" "-X main.version=${version}"
@@ -26,4 +25,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ benley fpletz willibutz globin ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
index 584382b47b73..8d753b04a324 100644
--- a/pkgs/servers/monitoring/prometheus/node-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/node-exporter.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "node_exporter";
   version = "0.18.1";
   rev = "v${version}";
 
-  goPackagePath = "github.com/prometheus/node_exporter";
 
   src = fetchFromGitHub {
     inherit rev;
@@ -19,8 +18,6 @@ buildGoPackage rec {
 
   buildFlagsArray = ''
     -ldflags=
-        -X ${goPackagePath}/vendor/github.com/prometheus/common/version.Version=${version}
-        -X ${goPackagePath}/vendor/github.com/prometheus/common/version.Revision=${rev}
   '';
 
   meta = with stdenv.lib; {
@@ -30,4 +27,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ benley fpletz globin ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/prometheus/snmp-exporter.nix b/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
index ed2ed29ab898..adf856a35fe2 100644
--- a/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/snmp-exporter.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, net-snmp }:
+{ stdenv, buildGoModule, fetchFromGitHub, net-snmp }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "snmp_exporter";
   version = "0.17.0";
 
-  goPackagePath = "github.com/prometheus/snmp_exporter";
 
   src = fetchFromGitHub {
     owner = "prometheus";
@@ -24,4 +23,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ oida willibutz ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/monitoring/prometheus/statsd-exporter.nix b/pkgs/servers/monitoring/prometheus/statsd-exporter.nix
index cc6b55cac220..4835357a38cb 100644
--- a/pkgs/servers/monitoring/prometheus/statsd-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/statsd-exporter.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "statsd_exporter";
   version = "0.9.0";
   rev = version;
 
-  goPackagePath = "github.com/prometheus/statsd_exporter";
 
   src = fetchFromGitHub {
     rev = "v${version}";
@@ -21,4 +20,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ benley ivan ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/nats-server/default.nix b/pkgs/servers/nats-server/default.nix
index 3685589fa70a..262679044a02 100644
--- a/pkgs/servers/nats-server/default.nix
+++ b/pkgs/servers/nats-server/default.nix
@@ -1,12 +1,11 @@
-{  buildGoPackage, fetchFromGitHub, lib  }:
+{  buildGoModule, fetchFromGitHub, lib  }:
 
 with lib;
 
-buildGoPackage rec {
+buildGoModule rec {
   pname   = "nats-server";
   version = "2.1.0";
 
-  goPackagePath = "github.com/nats-io/${pname}";
 
   src = fetchFromGitHub {
     rev    = "v${version}";
@@ -22,4 +21,4 @@ buildGoPackage rec {
     homepage = "https://nats.io/";
     platforms = platforms.all;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/nats-streaming-server/default.nix b/pkgs/servers/nats-streaming-server/default.nix
index efaec689a1ab..29f0ea8e199e 100644
--- a/pkgs/servers/nats-streaming-server/default.nix
+++ b/pkgs/servers/nats-streaming-server/default.nix
@@ -1,11 +1,10 @@
-{  buildGoPackage, fetchFromGitHub, lib  }:
+{  buildGoModule, fetchFromGitHub, lib  }:
 
 with lib;
 
-buildGoPackage rec {
+buildGoModule rec {
   pname   = "nats-streaming-server";
   version = "0.16.2";
-  goPackagePath = "github.com/nats-io/${pname}";
 
   src = fetchFromGitHub {
     rev    = "v${version}";
@@ -21,4 +20,4 @@ buildGoPackage rec {
     homepage = "https://nats.io/";
     platforms = platforms.all;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/nginx-sso/default.nix b/pkgs/servers/nginx-sso/default.nix
index 769a8605f032..a1702a2714a0 100644
--- a/pkgs/servers/nginx-sso/default.nix
+++ b/pkgs/servers/nginx-sso/default.nix
@@ -1,11 +1,10 @@
-{ buildGoPackage, fetchFromGitHub, stdenv }:
+{ buildGoModule, fetchFromGitHub, stdenv }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "nginx-sso";
   version = "0.24.1";
   rev = "v${version}";
 
-  goPackagePath = "github.com/Luzifer/nginx-sso";
 
   src = fetchFromGitHub {
     inherit rev;
@@ -26,4 +25,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ delroth ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/nosql/victoriametrics/default.nix b/pkgs/servers/nosql/victoriametrics/default.nix
index eb956b130edf..21eb0341a463 100644
--- a/pkgs/servers/nosql/victoriametrics/default.nix
+++ b/pkgs/servers/nosql/victoriametrics/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "VictoriaMetrics";
   version = "1.34.7";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0k4l3nq1d6f5qjx8svgga0ygv9mmhykvs3n3xr824ih6d0vrkzbg";
   };
 
-  goPackagePath = "github.com/VictoriaMetrics/VictoriaMetrics";
 
   meta = with lib; {
     homepage = "https://victoriametrics.com/";
@@ -19,4 +18,4 @@ buildGoPackage rec {
     license = licenses.asl20;
     maintainers = [ maintainers.yorickvp ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/servers/serf/default.nix b/pkgs/servers/serf/default.nix
index 8129cb5ad8e3..eb84bc3e2b01 100644
--- a/pkgs/servers/serf/default.nix
+++ b/pkgs/servers/serf/default.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "serf";
   version = "0.8.1";
   rev = "v${version}";
 
-  goPackagePath = "github.com/hashicorp/serf";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
@@ -21,4 +20,4 @@ buildGoPackage rec {
     license = licenses.mpl20;
     maintainers = with maintainers; [ pradeepchhetri ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/X11/grobi/default.nix b/pkgs/tools/X11/grobi/default.nix
index a2cca87edc08..acb106455c83 100644
--- a/pkgs/tools/X11/grobi/default.nix
+++ b/pkgs/tools/X11/grobi/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, fetchFromGitHub, buildGoPackage }:
+{ stdenv, fetchFromGitHub, buildGoModule }:
 
-buildGoPackage {
+buildGoModule {
   version = "0.5.1";
   pname = "grobi";
 
-  goPackagePath = "github.com/fd0/grobi";
 
   src = fetchFromGitHub {
     rev = "5ddc167b9e4f84755a515828360abda15c54b7de";
@@ -19,4 +18,4 @@ buildGoPackage {
     license = with licenses; [ bsd2 ];
     platforms   = platforms.linux;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
index a21a3ebdde11..ace0b4f341b9 100644
--- a/pkgs/tools/admin/boulder/default.nix
+++ b/pkgs/tools/admin/boulder/default.nix
@@ -1,4 +1,4 @@
-{ buildGoPackage
+{ buildGoModule
 , libtool
 , fetchFromGitHub
 , lib
@@ -7,12 +7,11 @@
 let
   version = "release-2019-10-13";
 
-in buildGoPackage {
+in buildGoModule {
 
   pname = "boulder";
   inherit version;
 
-  goPackagePath = "github.com/letsencrypt/boulder";
 
   buildInputs = [ libtool ];
 
@@ -30,4 +29,4 @@ in buildGoPackage {
     maintainers = [ ];
   };
 
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/admin/pebble/default.nix b/pkgs/tools/admin/pebble/default.nix
index 4813f86ea641..2d4aafded865 100644
--- a/pkgs/tools/admin/pebble/default.nix
+++ b/pkgs/tools/admin/pebble/default.nix
@@ -1,4 +1,4 @@
-{ buildGoPackage
+{ buildGoModule
 , fetchFromGitHub
 , lib
 }:
@@ -6,9 +6,8 @@
 let
   version = "v2.3.0";
   pname = "pebble";
-in buildGoPackage {
+in buildGoModule {
   inherit pname version;
-  goPackagePath = "github.com/letsencrypt/${pname}";
 
   src = fetchFromGitHub {
     owner = "letsencrypt";
@@ -23,4 +22,4 @@ in buildGoPackage {
     license = [ lib.licenses.mpl20 ];
     maintainers = lib.teams.acme.members;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
index f366533f9bfa..5c251ad99c5c 100644
--- a/pkgs/tools/backup/restic/default.nix
+++ b/pkgs/tools/backup/restic/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, lib, buildGoPackage, fetchFromGitHub, installShellFiles, nixosTests}:
+{ stdenv, lib, buildGoModule, fetchFromGitHub, installShellFiles, nixosTests}:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "restic";
   version = "0.9.6";
 
-  goPackagePath = "github.com/restic/restic";
 
   src = fetchFromGitHub {
     owner = "restic";
@@ -35,4 +34,4 @@ buildGoPackage rec {
     license = licenses.bsd2;
     maintainers = [ maintainers.mbrgm ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/backup/restic/rest-server.nix b/pkgs/tools/backup/restic/rest-server.nix
index 45a4df74b15d..7ca51b14ddf7 100644
--- a/pkgs/tools/backup/restic/rest-server.nix
+++ b/pkgs/tools/backup/restic/rest-server.nix
@@ -1,10 +1,9 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "restic-rest-server";
   version = "0.9.7";
 
-  goPackagePath = "github.com/restic/rest-server";
 
   src = fetchFromGitHub {
     owner = "restic";
@@ -14,7 +13,6 @@ buildGoPackage rec {
   };
 
   buildPhase = ''
-    cd go/src/${goPackagePath}
     go run build.go
   '';
 
@@ -29,4 +27,4 @@ buildGoPackage rec {
     license = licenses.bsd2;
     maintainers = with maintainers; [ dotlambda ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/graphics/wallutils/default.nix b/pkgs/tools/graphics/wallutils/default.nix
index 7425056cfae3..5bce26f50bce 100644
--- a/pkgs/tools/graphics/wallutils/default.nix
+++ b/pkgs/tools/graphics/wallutils/default.nix
@@ -1,8 +1,8 @@
-{ buildGoPackage, fetchFromGitHub, lib
+{ buildGoModule, fetchFromGitHub, lib
 , wayland, libX11, xbitmaps, libXcursor, libXmu, libXpm
 }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "wallutils";
   version = "5.9.0";
 
@@ -13,7 +13,6 @@ buildGoPackage rec {
     sha256 = "17xw1311xpmi5c8mwa9yvn4pxa7g4n09j84lvy61gmxc5m128fwy";
   };
 
-  goPackagePath = "github.com/xyproto/wallutils";
 
   patches = [ ./lscollection-Add-NixOS-paths-to-DefaultWallpaperDirectories.patch ];
 
@@ -31,4 +30,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ primeos ];
     platforms = platforms.linux;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
index e261b95fde5a..5ea017bc1fba 100644
--- a/pkgs/tools/misc/direnv/default.nix
+++ b/pkgs/tools/misc/direnv/default.nix
@@ -1,9 +1,8 @@
-{ stdenv, fetchFromGitHub, buildGoPackage, bash }:
+{ stdenv, fetchFromGitHub, buildGoModule, bash }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "direnv";
   version = "2.21.3";
-  goPackagePath = "github.com/direnv/direnv";
 
   src = fetchFromGitHub {
     owner = "direnv";
@@ -13,7 +12,6 @@ buildGoPackage rec {
   };
 
   postConfigure = ''
-    cd $NIX_BUILD_TOP/go/src/$goPackagePath
   '';
 
   # we have no bash at the moment for windows
@@ -45,4 +43,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ zimbatm ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/misc/lazydocker/default.nix b/pkgs/tools/misc/lazydocker/default.nix
index b63892178d91..aa91626fa94e 100644
--- a/pkgs/tools/misc/lazydocker/default.nix
+++ b/pkgs/tools/misc/lazydocker/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "lazydocker";
   version = "0.8";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "02x03nmkbj0133bziaqmqlh3x515w3n01iqvg7q6b55r7nan7hv7";
   };
 
-  goPackagePath = "github.com/jesseduffield/lazydocker";
 
   subPackages = [ "." ];
 
@@ -21,4 +20,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ das-g filalex77 ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
index c3e9a0dc2ff2..f650dce5e44d 100644
--- a/pkgs/tools/misc/mongodb-tools/default.nix
+++ b/pkgs/tools/misc/mongodb-tools/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, buildGoPackage
+, buildGoModule
 , fetchFromGitHub
 , openssl
 , pkgconfig
@@ -21,11 +21,10 @@ let
   ];
   version = "4.2.0";
 
-in buildGoPackage {
+in buildGoModule {
   pname = "mongo-tools";
   inherit version;
 
-  goPackagePath = "github.com/mongodb/mongo-tools";
   subPackages = tools;
 
   src = fetchFromGitHub {
@@ -45,7 +44,6 @@ in buildGoPackage {
     runHook preBuild
 
     ${stdenv.lib.concatMapStrings (t: ''
-      go build -o "$out/bin/${t}" -tags ssl -ldflags "-s -w" $goPackagePath/${t}/main
     '') tools}
 
     runHook postBuild
@@ -56,4 +54,4 @@ in buildGoPackage {
     description = "Tools for the MongoDB";
     license = lib.licenses.asl20;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
index ac06b44055c1..11ad53aa96e7 100644
--- a/pkgs/tools/misc/noti/default.nix
+++ b/pkgs/tools/misc/noti/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, lib, buildGoPackage, fetchFromGitHub
+{ stdenv, lib, buildGoModule, fetchFromGitHub
 , Cocoa ? null }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "noti";
   version = "3.4.0";
 
@@ -14,10 +14,8 @@ buildGoPackage rec {
 
   buildInputs = lib.optional stdenv.isDarwin Cocoa;
 
-  goPackagePath = "github.com/variadico/noti";
 
   preBuild = ''
-    buildFlagsArray+=("-ldflags" "-X ${goPackagePath}/internal/command.Version=${version}")
   '';
 
   postInstall = ''
@@ -37,4 +35,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ stites marsam ];
     platforms = platforms.all;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index dc29a95d92b0..b2422ac295ac 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -1,11 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, buildGoPackage, makeWrapper, pythonPackages, pkgconfig, systemd, hostname, extraTags ? [] }:
+{ lib, stdenv, fetchFromGitHub, buildGoModule, makeWrapper, pythonPackages, pkgconfig, systemd, hostname, extraTags ? [] }:
 
 let
   # keep this in sync with github.com/DataDog/agent-payload dependency
   payloadVersion = "4.7.1";
   python = pythonPackages.python;
 
-in buildGoPackage rec {
+in buildGoModule rec {
   pname = "datadog-agent";
   version = "6.11.2";
   owner   = "DataDog";
@@ -24,8 +24,6 @@ in buildGoPackage rec {
     "cmd/py-launcher"
     "cmd/trace-agent"
   ];
-  goDeps = ./datadog-agent-deps.nix;
-  goPackagePath = "github.com/${owner}/${repo}";
 
 
   nativeBuildInputs = [ pkgconfig makeWrapper ];
@@ -35,10 +33,6 @@ in buildGoPackage rec {
 
   preBuild = let
     ldFlags = stdenv.lib.concatStringsSep " " [
-      "-X ${goPackagePath}/pkg/version.Commit=${src.rev}"
-      "-X ${goPackagePath}/pkg/version.AgentVersion=${version}"
-      "-X ${goPackagePath}/pkg/serializer.AgentPayloadVersion=${payloadVersion}"
-      "-X ${goPackagePath}/pkg/collector/py.pythonHome=${python}"
       "-r ${python}/lib"
     ];
   in ''
@@ -78,4 +72,4 @@ in buildGoPackage rec {
     platforms   = platforms.all;
     maintainers = with maintainers; [ thoughtpolice domenkozar rvl ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/networking/dd-agent/datadog-process-agent.nix b/pkgs/tools/networking/dd-agent/datadog-process-agent.nix
index 8f1294eb751a..bc791b17ebd0 100644
--- a/pkgs/tools/networking/dd-agent/datadog-process-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-process-agent.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, buildGoPackage  }:
+{ stdenv, fetchFromGitHub, buildGoModule  }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "datadog-process-agent";
   version = "6.11.1";
   owner   = "DataDog";
@@ -12,8 +12,6 @@ buildGoPackage rec {
     sha256 = "0fc2flm0pa44mjxvn4fan0mkvg9yyg27w68xdgrnpdifj99kxxjf";
   };
 
-  goDeps = ./datadog-process-agent-deps.nix;
-  goPackagePath = "github.com/${owner}/${repo}";
 
   meta = with stdenv.lib; {
     description = "Live process collector for the DataDog Agent v6";
@@ -22,4 +20,4 @@ buildGoPackage rec {
     platforms   = platforms.all;
     maintainers = with maintainers; [ domenkozar rvl ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/networking/dnscrypt-proxy2/default.nix b/pkgs/tools/networking/dnscrypt-proxy2/default.nix
index 7f16d9478f3f..8665b742686d 100644
--- a/pkgs/tools/networking/dnscrypt-proxy2/default.nix
+++ b/pkgs/tools/networking/dnscrypt-proxy2/default.nix
@@ -1,10 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "dnscrypt-proxy2";
   version = "2.0.42";
 
-  goPackagePath = "github.com/jedisct1/dnscrypt-proxy";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
@@ -21,4 +20,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ atemu waynr ];
     platforms = with platforms; unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/package-management/gx/go/default.nix b/pkgs/tools/package-management/gx/go/default.nix
index 652edf95e550..96852ab25d27 100644
--- a/pkgs/tools/package-management/gx/go/default.nix
+++ b/pkgs/tools/package-management/gx/go/default.nix
@@ -1,14 +1,13 @@
 # This file was generated by go2nix.
-{ stdenv, buildGoPackage, fetchgit
+{ stdenv, buildGoModule, fetchgit
 , gx
 }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "gx-go";
   version = "1.9.0";
   rev = "refs/tags/v${version}";
 
-  goPackagePath = "github.com/whyrusleeping/gx-go";
 
   src = fetchgit {
     inherit rev;
@@ -16,11 +15,9 @@ buildGoPackage rec {
     sha256 = "0fdy4b3ymqw6hzvvjwq37mfrdmizc8lxm53axw93n3x6118na9jc";
   };
 
-  goDeps = ./deps.nix;
 
   extraSrcs = [
     {
-      goPackagePath = gx.goPackagePath;
       src = gx.src;
     }
   ];
@@ -31,4 +28,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ zimbatm ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/package-management/nixops/nixops-dns.nix b/pkgs/tools/package-management/nixops/nixops-dns.nix
index cf633a65ca53..0c077c5d7e09 100644
--- a/pkgs/tools/package-management/nixops/nixops-dns.nix
+++ b/pkgs/tools/package-management/nixops/nixops-dns.nix
@@ -1,13 +1,11 @@
 { lib
-, buildGoPackage
+, buildGoModule
 , fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "nixops-dns";
   version = "1.0";
 
-  goDeps = ./deps.nix;
-  goPackagePath = "github.com/kamilchm/nixops-dns";
 
   src = fetchFromGitHub {
     owner = "kamilchm";
@@ -22,4 +20,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ kamilchm sorki ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/security/aws-okta/default.nix b/pkgs/tools/security/aws-okta/default.nix
index fe7d5e69f4d5..291f911d9454 100644
--- a/pkgs/tools/security/aws-okta/default.nix
+++ b/pkgs/tools/security/aws-okta/default.nix
@@ -1,10 +1,9 @@
-{ buildGoPackage, fetchFromGitHub, libusb1, pkgconfig, stdenv, libiconv }:
+{ buildGoModule, fetchFromGitHub, libusb1, pkgconfig, stdenv, libiconv }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "aws-okta";
   version = "0.26.3";
 
-  goPackagePath = "github.com/segmentio/aws-okta";
 
   src = fetchFromGitHub {
     owner = "segmentio";
@@ -13,7 +12,6 @@ buildGoPackage rec {
     sha256 = "0n6xm3yv0lxfapchzfrqi05hk918n4lh1hcp7gq7hybam93rld96";
   };
 
-  goDeps = ./deps.nix;
 
   buildFlags = [ "--tags" "release" ];
 
@@ -29,4 +27,4 @@ buildGoPackage rec {
     homepage = "https://github.com/segmentio/aws-okta";
     downloadPage = "https://github.com/segmentio/aws-okta";
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/security/keybase/kbfs.nix b/pkgs/tools/security/keybase/kbfs.nix
index e9284e7230fb..28a4ddf6c695 100644
--- a/pkgs/tools/security/keybase/kbfs.nix
+++ b/pkgs/tools/security/keybase/kbfs.nix
@@ -1,11 +1,10 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, keybase }:
+{ stdenv, buildGoModule, fetchFromGitHub, keybase }:
 
-buildGoPackage {
+buildGoModule {
   pname = "kbfs";
 
   inherit (keybase) src version;
 
-  goPackagePath = "github.com/keybase/client";
   subPackages = [ "go/kbfs/kbfsfuse" "go/kbfs/redirector" "go/kbfs/kbfsgit/git-remote-keybase" ];
 
   dontRenameImports = true;
@@ -19,4 +18,4 @@ buildGoPackage {
     maintainers = with maintainers; [ avaq rvolosatovs bennofs np ];
     license = licenses.bsd3;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index 515b5884999e..d4e0ff595921 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchFromGitHub, buildGoPackage, installShellFiles }:
+{ stdenv, fetchFromGitHub, buildGoModule, installShellFiles }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "vault";
   version = "1.4.1";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "0fbbvihvlzh95rrk65bwxfcam6y57q0yffq8dzvcbm3i0ap7ndar";
   };
 
-  goPackagePath = "github.com/hashicorp/vault";
 
   subPackages = [ "." ];
 
@@ -34,4 +33,4 @@ buildGoPackage rec {
     license = licenses.mpl20;
     maintainers = with maintainers; [ rushmorem lnl7 offline pradeepchhetri ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
index e1e5e100bd11..ff1f23e850dd 100644
--- a/pkgs/tools/security/verifpal/default.nix
+++ b/pkgs/tools/security/verifpal/default.nix
@@ -1,15 +1,13 @@
 { lib
 , fetchgit
-, buildGoPackage
+, buildGoModule
 , pigeon
 }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "verifpal";
   version = "0.7.5";
 
-  goPackagePath = "github.com/SymbolicSoft/verifpal";
-  goDeps = ./deps.nix;
 
   src = fetchgit {
     url = "https://source.symbolic.software/verifpal/verifpal.git";
@@ -24,12 +22,10 @@ buildGoPackage rec {
   '';
 
   buildPhase = ''
-    make -C go/src/$goPackagePath parser linux
   '';
 
   installPhase = ''
     mkdir -p $out/bin
-    cp go/src/$goPackagePath/build/bin/linux/verifpal $out/bin/
   '';
 
   meta = {
@@ -39,4 +35,4 @@ buildGoPackage rec {
     license = with lib.licenses; [ gpl3 ];
     platforms = [ "x86_64-linux" ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/system/goreman/default.nix b/pkgs/tools/system/goreman/default.nix
index 22918f14145c..735ba271c0af 100644
--- a/pkgs/tools/system/goreman/default.nix
+++ b/pkgs/tools/system/goreman/default.nix
@@ -1,9 +1,8 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
-buildGoPackage rec {
+{ lib, buildGoModule, fetchFromGitHub }:
+buildGoModule rec {
   pname = "goreman";
   version = "0.2.1";
 
-  goPackagePath = "github.com/mattn/goreman";
   subPackages = ["."];
 
   src = fetchFromGitHub {
@@ -19,5 +18,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ zimbatm ];
   };
-}
-
+}
\ No newline at end of file
diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
index 3f23624071f4..dfa044ead0f5 100644
--- a/pkgs/tools/system/systemd-journal2gelf/default.nix
+++ b/pkgs/tools/system/systemd-journal2gelf/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "SystemdJournal2Gelf-unstable";
   version = "20190702";
 
@@ -12,7 +12,6 @@ buildGoPackage rec {
     fetchSubmodules = true;
   };
 
-  goPackagePath = "github.com/parse-nl/SystemdJournal2Gelf";
 
   meta = with stdenv.lib; {
     description = "Export entries from systemd's journal and send them to a graylog server using gelf";
@@ -20,4 +19,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ fadenb fpletz ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
index 6035c2950a96..d9a418b77231 100644
--- a/pkgs/tools/text/vale/default.nix
+++ b/pkgs/tools/text/vale/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "vale";
   version = "2.0.0";
 
@@ -13,7 +13,6 @@ buildGoPackage rec {
     sha256 = "068973ayd883kzkxl60lpammf3icjz090nw07kfccvhcf24x07bh";
   };
 
-  goPackagePath = "github.com/errata-ai/vale";
 
   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
 
@@ -23,4 +22,4 @@ buildGoPackage rec {
     license = licenses.mit;
     maintainers = [ maintainers.marsam ];
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/text/xurls/default.nix b/pkgs/tools/text/xurls/default.nix
index 30cc825c6627..597cfe032066 100644
--- a/pkgs/tools/text/xurls/default.nix
+++ b/pkgs/tools/text/xurls/default.nix
@@ -1,6 +1,6 @@
-{ buildGoPackage, stdenv, fetchFromGitHub }:
+{ buildGoModule, stdenv, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   version = "2.0.0";
   pname = "xurls";
 
@@ -11,7 +11,6 @@ buildGoPackage rec {
     sha256 = "1jdjwlp19r8cb7vycyrjmpwf8dz2fzrqphq4lkvy9x2v7x0kksx8";
   };
 
-  goPackagePath = "mvdan.cc/xurls/v2";
   subPackages = [ "cmd/xurls" ];
 
   meta = with stdenv.lib; {
@@ -21,4 +20,4 @@ buildGoPackage rec {
     platforms = platforms.unix;
     license = licenses.bsd3;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/tools/virtualization/govc/default.nix b/pkgs/tools/virtualization/govc/default.nix
index 1595af847701..efba4a846caa 100644
--- a/pkgs/tools/virtualization/govc/default.nix
+++ b/pkgs/tools/virtualization/govc/default.nix
@@ -1,10 +1,9 @@
-{ lib, fetchFromGitHub, buildGoPackage }:
+{ lib, fetchFromGitHub, buildGoModule }:
   
-buildGoPackage rec {
+buildGoModule rec {
   pname = "govc";
   version = "0.21.0";
 
-  goPackagePath = "github.com/vmware/govmomi";
 
   subPackages = [ "govc" ];
 
@@ -21,4 +20,4 @@ buildGoPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nicknovitski ];
   };
-}
+}
\ No newline at end of file
