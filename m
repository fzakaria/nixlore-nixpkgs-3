From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] add `github-release` and `s3` resource types
Date: Wed, 09 Jan 2019 07:45:15 +0000
Message-ID: <53691.patch.c8836c2761ff@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/c8836c2761ffd88ffcdf038d5766f67cebe451b9
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse/assets/resources/default.nix    |   5 +
 .../github-release-resource/default.nix       |  79 ++++++++
 .../github-release-resource/deps.nix          | 102 +++++++++++
 .../assets/resources/s3-resource/default.nix  |  89 +++++++++
 .../assets/resources/s3-resource/deps.nix     | 172 ++++++++++++++++++
 5 files changed, 447 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/deps.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/deps.nix

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
index c8524330ea56..595962ccc07f 100644
--- a/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
@@ -3,9 +3,14 @@ rec {
 
   git = callPackage ./git-resource {};
 
+  github-release = callPackage ./github-release-resource {};
+
   docker-image = callPackage ./docker-image-resource {};
 
   registry-image = callPackage ./registry-image-resource {};
 
+  s3 = callPackage ./s3-resource {};
+
   time = callPackage ./time-resource {};
+
 }
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix
new file mode 100644
index 000000000000..ddc50fc93961
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/default.nix
@@ -0,0 +1,79 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+}:
+let
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "github-release-resource";
+    rev = "v${version}";
+    sha256 = "0zb0lcl9rrj4zai0w709cv0c7mpmyc68c2q1qbh6nfsm3r55d7nb";
+  };
+  github-release-resource = buildGoPackage {
+    name = "docker-image-resource";
+    inherit src;
+    goPackagePath = "github.com/concourse/github-release-resource";
+    goDeps = ./deps.nix;
+  };
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [
+      cacert
+      tzdata
+    ];
+    postBuild = ''
+      mkdir -p $out/opt/resource
+      cp -a ${github-release-resource}/bin/. $out/opt/resource/
+    '';
+  };
+
+  image =
+    dockerTools.buildImage {
+      name = "github-release-resource";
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
+        cat >etc/nsswitch.conf <<EOF
+        hosts: files dns
+        EOF
+      '';
+    };
+
+  dir =
+    runCommand
+    "github-release-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "github-release";
+        inherit version;
+        privileged = false;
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
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/deps.nix
new file mode 100644
index 000000000000..dcac00fe52b4
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/github-release-resource/deps.nix
@@ -0,0 +1,102 @@
+[
+
+  {
+    goPackagePath = "github.com/cppforlife/go-semi-semantic";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cppforlife/go-semi-semantic";
+      rev = "6d81a57cf024";
+      sha256 = "1bbvggkk6cd2ny9nk6mll3kgq4jivj8pn7gl749fq2zav6xv2qc6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/golang/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/protobuf";
+      rev = "45bba206dd52";
+      sha256 = "01w07rwhpchaw59c9l7y027kqi79pzcgz3riv93nfl8zrrgqr0lw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/go-github";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-github";
+      rev = "ebfec748347a";
+      sha256 = "00k292dvg5fwi8iks2q55sdqv88diij66v7p09l39fj1ibb210aw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/go-querystring";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-querystring";
+      rev = "9235644dd9e5";
+      sha256 = "0q398679fwp7vlnpd2rlzz452a7a4qvpcspak81psfl3xwimpzgq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/colorstring";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/colorstring";
+      rev = "8631ce90f286";
+      sha256 = "1yym40wq0w7ih90aq4cfkibhd0783mws2fp7rl602ann22ysb3hv";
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
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "f841c39de738";
+      sha256 = "169jzl5x0k2sl5mv70wwrkz8lig2wab85n3ay2jmb5jpy8rq12a3";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/oauth2";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/oauth2";
+      rev = "7357e9616842";
+      sha256 = "0y8ns0nfz2crsnfr6nwbqvlb8bg654awjqdy402slnfncmsnvs37";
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
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix
new file mode 100644
index 000000000000..add35c5ac634
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/default.nix
@@ -0,0 +1,89 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+}:
+let
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "s3-resource";
+    rev = "v${version}";
+    sha256 = "10wh4yszkqrgnq0apfgvg6cccnifxiphfgf1g9klzf7qdkcx75mp";
+  };
+  s3-resource = buildGoPackage {
+    name = "docker-image-resource";
+    inherit src;
+    goPackagePath = "github.com/concourse/s3-resource";
+    goDeps = ./deps.nix;
+  };
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [
+      cacert
+      gnutar
+      gzip
+      tzdata
+      unzip
+      zip
+    ];
+    postBuild = ''
+      mkdir -p $out/opt/resource
+      cp -a ${s3-resource}/bin/. $out/opt/resource/
+    '';
+  };
+
+  image =
+    dockerTools.buildImage {
+      name = "s3-resource";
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
+    "s3-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "s3";
+        inherit version;
+        privileged = false;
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
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/deps.nix
new file mode 100644
index 000000000000..ebdab3d2e33e
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/s3-resource/deps.nix
@@ -0,0 +1,172 @@
+[
+
+  {
+    goPackagePath = "github.com/aws/aws-sdk-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/aws/aws-sdk-go";
+      rev = "v1.10.32";
+      sha256 = "032h91vwc9nkyn3sz794ik5l7vj9m2vssmzrznfhdfhl49j2vxbv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cheggaaa/pb";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cheggaaa/pb";
+      rev = "da1f27ad1d95";
+      sha256 = "1mj3208sgzla22j73rayklb1b0qk5n4ppq7n83s2qr3ilwz6q4rf";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cppforlife/go-semi-semantic";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cppforlife/go-semi-semantic";
+      rev = "576b6af77ae4";
+      sha256 = "116z6dnavnh7pz4sgi4g1pir5vm0d9rzjb580iysnpg4sdpdx1if";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/fatih/color";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/color";
+      rev = "e8e01ee22a7d";
+      sha256 = "1660g29qhshk6zxhpnc0f52m69jdqqdw2ccbkqw9y4kilnripfvl";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-ini/ini";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-ini/ini";
+      rev = "v1.23.0";
+      sha256 = "1n09b7ypbayhk6x7qi3g3hrqjlmj5yszwl5d8jykjd5azp6h8sb8";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/h2non/filetype";
+    fetch = {
+      type = "git";
+      url = "https://github.com/h2non/filetype";
+      rev = "0df83c38d14f";
+      sha256 = "0013rnk87hdxbzdkypabparmxm8byh7i3y2yh44c7rv0gzmdggmd";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jmespath/go-jmespath";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jmespath/go-jmespath";
+      rev = "bd40a432e4c7";
+      sha256 = "1kgzwiyqn24ba9kgpjxlq1h746gnyby0psbjj9mp2yx0h1i0kc4z";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-colorable";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-colorable";
+      rev = "v0.0.7";
+      sha256 = "0ch5sfcpmqczsh8kjbwpzdw31lacbkfyzvpzh4disnhhydbxjq0d";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-isatty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-isatty";
+      rev = "30a891c33c7c";
+      sha256 = "03gsxn89pgkj4jkxm9avnj4f0ckvcskc6fj2lcd98l3akrz50ndg";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/colorstring";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/colorstring";
+      rev = "8631ce90f286";
+      sha256 = "1yym40wq0w7ih90aq4cfkibhd0783mws2fp7rl602ann22ysb3hv";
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
+    goPackagePath = "github.com/olekukonko/ts";
+    fetch = {
+      type = "git";
+      url = "https://github.com/olekukonko/ts";
+      rev = "ecf753e7c962";
+      sha256 = "0axyv367h9j5r1gv6kywsav7bmp2yp9zvj6628ikgrj03i33m062";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/ginkgo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/ginkgo";
+      rev = "a23f924ce96d";
+      sha256 = "1ghl8d1i53wl3vvrmizj8m1r13fz6pqckgk4y8l0dr8vmhdsv885";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/gomega";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/gomega";
+      rev = "f1f0f388b31e";
+      sha256 = "0c983a2yjgzgvnizpmvll9qlg5j1s3awc8rf3vppdy6xzwvjmqgr";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "a646d33e2ee3";
+      sha256 = "1jniqg2nv5zhdzfm9gwfx0s9q8mwxrgcxdbkd6cddk9w0qgji9dc";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/h2non/filetype.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/h2non/filetype.v1";
+      rev = "v1.0.1";
+      sha256 = "17f3fymrw7p4cdc1i92d9a4jdbs4x348cmz7ns32dfmxmd4fjzrp";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "a5b47d31c556";
+      sha256 = "0v6l48fshdjrqzyq1kwn22gy7vy434xdr1i0lm3prsf6jbln9fam";
+    };
+  }
+]
