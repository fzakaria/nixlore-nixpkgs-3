From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] semver resource and concourse-pipeline resource
Date: Wed, 09 Jan 2019 07:45:28 +0000
Message-ID: <53691.patch.75ec9c13d4b5@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/75ec9c13d4b53649060271035654756de4878e56
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse-pipeline-resource/default.nix   |  92 +++++++++
 .../concourse-pipeline-resource/deps.nix      |  63 ++++++
 .../concourse/assets/resources/default.nix    |   8 +-
 .../resources/semver-resource/default.nix     |  95 +++++++++
 .../assets/resources/semver-resource/deps.nix | 183 ++++++++++++++++++
 5 files changed, 439 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/deps.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/deps.nix

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
new file mode 100644
index 000000000000..2647e9278811
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/default.nix
@@ -0,0 +1,92 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+  stdenv,
+}:
+let
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "concourse-pipeline-resource";
+    rev = "v${version}";
+    sha256 = "00pv4srqhh8sip4cahhvgs07xfi7cps66jyp1ri0b4nn7vkwlng2";
+  };
+
+  concourse-pipeline-resource = buildGoPackage {
+    name = "concourse-pipeline-resource";
+    inherit src version;
+    goPackagePath = "github.com/concourse/concourse-pipeline-resource";
+    subPackages = [ "cmd/in" "cmd/out" "cmd/check" ];
+    goDeps = ./deps.nix;
+  };
+
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [
+      bashInteractive
+      cacert
+      tzdata
+    ];
+    postBuild = ''
+      mkdir -p $out/opt/resource
+      pushd $out
+        ln -st opt/resource/ ${concourse-pipeline-resource}/bin/*
+      popd
+    '';
+  };
+
+  image =
+    dockerTools.buildImageWithNixDb {
+      name = "concourse-pipeline-resource";
+      tag = "latest";
+      contents = env;
+      config.Env = [
+        "PATH=/bin"
+        "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+        "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+      ];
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
+    };
+
+  dir =
+    runCommand
+    "concourse-pipeline-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "concourse-pipeline";
+        inherit version;
+      };
+      src = image;
+      passAsFile = [ "metadata" ];
+    }
+    ''
+      mkdir -p $out
+      tar -xzf $src
+      for layer in `find . -name 'layer.tar'`; do
+          gzip -c $layer > $out/rootfs.tgz
+      done
+      cp $metadataPath $out/resource_metadata.json
+    '';
+in
+{
+  inherit dir version src;
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/deps.nix
new file mode 100644
index 000000000000..c3fbf933a27f
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/deps.nix
@@ -0,0 +1,63 @@
+# file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
+[
+
+  {
+    goPackagePath = "github.com/golang/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/protobuf";
+      rev = "1111461c3593";
+      sha256 = "12py0r0vfn5gb2cgzwd3bqi8lqg1jgp805nw7md8fb44sl5qsyvg";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/ginkgo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/ginkgo";
+      rev = "5437a97bf824";
+      sha256 = "1rs5k5nawhrhk8q5nxmwksk9xsad7rxp941jnw61k1b9354f5ypc";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/gomega";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/gomega";
+      rev = "c73e51675ad2";
+      sha256 = "07q1zbmq0qdkh08kshl38lci42n738wilsrnk504i46k085xymxm";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/robdimsdale/sanitizer";
+    fetch = {
+      type = "git";
+      url = "https://github.com/robdimsdale/sanitizer";
+      rev = "ab2334cb7539";
+      sha256 = "0dc5gh7rvpjmjb7w5g2a73qs5jni7dm23yqypfayxbgyr0ydf786";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/check.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/check.v1";
+      rev = "4f90aeace3a2";
+      sha256 = "0lc9dpdwy5vq6slli16m4883qrdxv35fyn4la4nj3hv2239jdsnv";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "a83829b6f129";
+      sha256 = "1m4dsmk90sbi17571h6pld44zxz7jc4lrnl4f27dpd1l8g5xvjhh";
+    };
+  }
+]
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
index 595962ccc07f..5cb0fc057e4e 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
@@ -1,16 +1,20 @@
 { callPackage }:
 rec {
 
+  concourse-pipeline = callPackage ./concourse-pipeline-resource {};
+
+  docker-image = callPackage ./docker-image-resource {};
+
   git = callPackage ./git-resource {};
 
   github-release = callPackage ./github-release-resource {};
 
-  docker-image = callPackage ./docker-image-resource {};
-
   registry-image = callPackage ./registry-image-resource {};
 
   s3 = callPackage ./s3-resource {};
 
+  semver = callPackage ./semver-resource {};
+
   time = callPackage ./time-resource {};
 
 }
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/default.nix
new file mode 100644
index 000000000000..bcc82cc64932
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/default.nix
@@ -0,0 +1,95 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+  stdenv,
+}:
+let
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "semver-resource";
+    rev = "v${version}";
+    sha256 = "1si772s5fzmv2m6q67i3b7x2lc27w8n3dcwimjdk0x8d26lfll31";
+  };
+
+  semver-resource = buildGoPackage {
+    name = "semver-resource";
+    inherit src version;
+    goPackagePath = "github.com/concourse/semver-resource";
+    subPackages = [ "in" "out" "check" ];
+    goDeps = ./deps.nix;
+  };
+
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [
+      bashInteractive
+      cacert
+      git
+      jq
+      openssh
+      tzdata
+    ];
+    postBuild = ''
+      mkdir -p $out/opt/resource
+      pushd $out
+        ln -st opt/resource/ ${semver-resource}/bin/*
+      popd
+    '';
+  };
+
+  image =
+    dockerTools.buildImageWithNixDb {
+      name = "semver-resource";
+      tag = "latest";
+      contents = env;
+      config.Env = [
+        "PATH=/bin"
+        "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+        "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+      ];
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
+    };
+
+  dir =
+    runCommand
+    "semver-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "semver";
+        inherit version;
+      };
+      src = image;
+      passAsFile = [ "metadata" ];
+    }
+    ''
+      mkdir -p $out
+      tar -xzf $src
+      for layer in `find . -name 'layer.tar'`; do
+          gzip -c $layer > $out/rootfs.tgz
+      done
+      cp $metadataPath $out/resource_metadata.json
+    '';
+in
+{
+  inherit dir version src;
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/deps.nix
new file mode 100644
index 000000000000..7249904f9d7c
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/semver-resource/deps.nix
@@ -0,0 +1,183 @@
+# file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
+[
+
+  {
+    goPackagePath = "cloud.google.com/go";
+    fetch = {
+      type = "git";
+      url = "https://code.googlesource.com/gocloud";
+      rev = "2b74e2e25316";
+      sha256 = "0rg570x4gw770k9dn55sl0waw4iwr7b1pnyga1fqql5haxph2qr5";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/aws/aws-sdk-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/aws/aws-sdk-go";
+      rev = "v1.8.35";
+      sha256 = "0dgpphnd7krnsnnsrnyrq3w5z9z15y9x7rjrsrpsajj7a4cmznzi";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/blang/semver";
+    fetch = {
+      type = "git";
+      url = "https://github.com/blang/semver";
+      rev = "v2.1.0";
+      sha256 = "11sinbf942dpyc9wdpidkhmqn438cfp5n8x3xqnmq9aszkld9hy7";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-ini/ini";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-ini/ini";
+      rev = "v1.8.6";
+      sha256 = "0xi8zr9qw38sdbv95c2ip31yczbm4axdvmj3ljyivn9xh2nbxfia";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/golang/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/protobuf";
+      rev = "83cd65fc365a";
+      sha256 = "0aq4x491j98ki3gbpj9racnvp0j1j17z7hyyg6v079a8dffy6xhj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/googleapis/gax-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/googleapis/gax-go";
+      rev = "2cadd475a3e9";
+      sha256 = "05c7h6nzdwjb0mvi09ykhqk9v3ckw1iqh3kyyyv7zx1l7c5h3xvh";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jmespath/go-jmespath";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jmespath/go-jmespath";
+      rev = "c01cf91b0118";
+      sha256 = "0gfrqwl648qngp77g8m1g9g7difggq2cac4ydjw9bpx4bd7mw1rw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/mapstructure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/mapstructure";
+      rev = "d2dd02622084";
+      sha256 = "1idj9h0g9z3s21y2hivaf1dknxhpd7yy0kn6wk3311hlr7s543j5";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/nu7hatch/gouuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/nu7hatch/gouuid";
+      rev = "179d4d0c4d8d";
+      sha256 = "1isyfix5w1wm26y3a15ha3nnpsxqaxz5ngq06hnh6c6y0inl2fwj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/ginkgo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/ginkgo";
+      rev = "c3a655f9b37a";
+      sha256 = "1rylhpkjzgjrrml258wqi437ys4wqb71781jd4dbmlp63j169lzp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/gomega";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/gomega";
+      rev = "7ce781ea776b";
+      sha256 = "01876g5h9mj8dv07pl4c16ymffdvkkc8jw5qp2j0i40bm95zgnl3";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/rackspace/gophercloud";
+    fetch = {
+      type = "git";
+      url = "https://github.com/rackspace/gophercloud";
+      rev = "f3d053460f7c";
+      sha256 = "0aym5l08s5cz0g72fkw7hlkcpr7jwa1xxq1m7rs3302qz0ky2qls";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "66aacef3dd8a";
+      sha256 = "1dz4ngdicsnl378pdv4fr8p0q83vxdsn8x9lf82nds16mhsxg18x";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/oauth2";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/oauth2";
+      rev = "9a379c6b3e95";
+      sha256 = "156wff8s9g3sxni2z80wky4v688pvdgfzxbpfp5rmqjvgqnifxkf";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/text";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/text";
+      rev = "e113a52b01bd";
+      sha256 = "0czh26bymn5m2x3y02pv10bxlz2qkvyypgcpdhcgxxicddkqx09x";
+    };
+  }
+
+  {
+    goPackagePath = "google.golang.org/api";
+    fetch = {
+      type = "git";
+      url = "https://code.googlesource.com/google-api-go-client";
+      rev = "955a3ae66b42";
+      sha256 = "02sd8rxya851kpxl0gpkr8wfa87kzrlmvi1q5zrrijn9wgp33f14";
+    };
+  }
+
+  {
+    goPackagePath = "google.golang.org/genproto";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-genproto";
+      rev = "ee236bd376b0";
+      sha256 = "0b878qjdqdfm274bpl2zgyh4vmbw1cpiin5sk5m4q1yy6zp6m9b7";
+    };
+  }
+
+  {
+    goPackagePath = "google.golang.org/grpc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/grpc/grpc-go";
+      rev = "8233e124e463";
+      sha256 = "06wyygyzx9lhjv793zc9f57ma51fqicw893y11psnmrgpg698id4";
+    };
+  }
+]
