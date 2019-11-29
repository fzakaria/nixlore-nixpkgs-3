From: "Ente" <ducksource@duckpond.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rmapi: init at v0.0.7
Date: Fri, 29 Nov 2019 18:00:07 +0000
Message-ID: <74657.patch.04c8dff74300@nixpkgs.nixlore.dev>
In-Reply-To: <74657@nixpkgs.nixlore.dev>
References: <74657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74657/commits/04c8dff74300b38b96d922e162104497597f7a78
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/rmapi/default.nix    |  34 ++++
 pkgs/applications/office/rmapi/deps.nix       | 192 ++++++++++++++++++
 pkgs/applications/office/rmapi/derivation.nix |  24 +++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 252 insertions(+)
 create mode 100644 pkgs/applications/office/rmapi/default.nix
 create mode 100644 pkgs/applications/office/rmapi/deps.nix
 create mode 100644 pkgs/applications/office/rmapi/derivation.nix

diff --git a/pkgs/applications/office/rmapi/default.nix b/pkgs/applications/office/rmapi/default.nix
new file mode 100644
index 000000000000..ee7104434b6f
--- /dev/null
+++ b/pkgs/applications/office/rmapi/default.nix
@@ -0,0 +1,34 @@
+{ callPackage, fetchFromGitHub, buildGoModule, buildEnv, stdenv}:
+
+let
+  pname = "rmapi";
+  version = "0.0.7";
+
+  repo = fetchFromGitHub {
+    owner = "juruen";
+    rev = "tags/v${version}";
+
+    repo = pname;
+    sha256 = "0m51gmrsdwasrlamg70186f22lb21pw79vkrqr13iqg2cszdlrva";
+  };
+in
+# The idea of the following was to keep the derivation.nix and deps.nix
+# in juren/rmapi. Sadly, this does not work becuase hydra does not support
+# import-from-derivation. For this reason, we have to manually copy the
+# two files into nixpkgs.
+# Reference:
+# * https://discourse.nixos.org/t/is-importing-a-derivation-from-another-repository-bad-practice/5016/4?u=enteee
+#  callPackage "${repo}/derivation.nix" {
+
+  callPackage ./derivation.nix {
+    buildGoModule = super: buildGoModule (super // {
+      name = "${pname}-${version}";
+      inherit version;
+      meta = super.meta // {
+        maintainers = [ stdenv.lib.maintainers.Enteee ];
+      };
+
+      # remove the folloing line once hydra supports IFDs
+      src = repo;
+    });
+  }
diff --git a/pkgs/applications/office/rmapi/deps.nix b/pkgs/applications/office/rmapi/deps.nix
new file mode 100644
index 000000000000..d3aae43240d9
--- /dev/null
+++ b/pkgs/applications/office/rmapi/deps.nix
@@ -0,0 +1,192 @@
+# file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
+[
+  {
+    goPackagePath = "github.com/abiosoft/ishell";
+    fetch = {
+      type = "git";
+      url = "https://github.com/abiosoft/ishell";
+      rev = "42a9bbfa0017";
+      sha256 = "1jjszdmxqbsabqjs4cbhhk3iax029vcwksvw59ksqrg7j7wz6bd4";
+    };
+  }
+  {
+    goPackagePath = "github.com/chzyer/logex";
+    fetch = {
+      type = "git";
+      url = "https://github.com/chzyer/logex";
+      rev = "v1.1.10";
+      sha256 = "08pbjj3wx9acavlwyr055isa8a5hnmllgdv5k6ra60l5y1brmlq4";
+    };
+  }
+  {
+    goPackagePath = "github.com/chzyer/readline";
+    fetch = {
+      type = "git";
+      url = "https://github.com/chzyer/readline";
+      rev = "f6d7a1f6fbf3";
+      sha256 = "1jbc50bymyqrbg7hq1ipir4z6cdd8s410nb450qrhpgxyy19bd61";
+    };
+  }
+  {
+    goPackagePath = "github.com/chzyer/test";
+    fetch = {
+      type = "git";
+      url = "https://github.com/chzyer/test";
+      rev = "a1ea475d72b1";
+      sha256 = "0rns2aqk22i9xsgyap0pq8wi4cfaxsri4d9q6xxhhyma8jjsnj2k";
+    };
+  }
+  {
+    goPackagePath = "github.com/davecgh/go-spew";
+    fetch = {
+      type = "git";
+      url = "https://github.com/davecgh/go-spew";
+      rev = "v1.1.1";
+      sha256 = "0hka6hmyvp701adzag2g26cxdj47g21x6jz4sc6jjz1mn59d474y";
+    };
+  }
+  {
+    goPackagePath = "github.com/fatih/color";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/color";
+      rev = "5df930a27be2";
+      sha256 = "1xqwvpn5jkp1xqvv9hx4h7cxrsnamryhy2pszcqpbm28dpd3airb";
+    };
+  }
+  {
+    goPackagePath = "github.com/flynn-archive/go-shlex";
+    fetch = {
+      type = "git";
+      url = "https://github.com/flynn-archive/go-shlex";
+      rev = "3f9db97f8568";
+      sha256 = "1j743lysygkpa2s2gii2xr32j7bxgc15zv4113b0q9jhn676ysia";
+    };
+  }
+  {
+    goPackagePath = "github.com/google/uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/uuid";
+      rev = "v1.1.1";
+      sha256 = "0hfxcf9frkb57k6q0rdkrmnfs78ms21r1qfk9fhlqga2yh5xg8zb";
+    };
+  }
+  {
+    goPackagePath = "github.com/jung-kurt/gofpdf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jung-kurt/gofpdf";
+      rev = "8baf016b4b80";
+      sha256 = "0mpq8330zn11rahlvkz571zvgyqp245smdazzkikpksac4sjvbnj";
+    };
+  }
+  {
+    goPackagePath = "github.com/kr/pretty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/pretty";
+      rev = "v0.1.0";
+      sha256 = "18m4pwg2abd0j9cn5v3k2ksk9ig4vlwxmlw9rrglanziv9l967qp";
+    };
+  }
+  {
+    goPackagePath = "github.com/kr/pty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/pty";
+      rev = "v1.1.1";
+      sha256 = "0383f0mb9kqjvncqrfpidsf8y6ns5zlrc91c6a74xpyxjwvzl2y6";
+    };
+  }
+  {
+    goPackagePath = "github.com/kr/text";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/text";
+      rev = "v0.1.0";
+      sha256 = "1gm5bsl01apvc84bw06hasawyqm4q84vx1pm32wr9jnd7a8vjgj1";
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-colorable";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-colorable";
+      rev = "v0.1.2";
+      sha256 = "0512jm3wmzkkn7d99x9wflyqf48n5ri3npy1fqkq6l6adc5mni3n";
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-isatty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-isatty";
+      rev = "v0.0.9";
+      sha256 = "0i3km37lajahh1y2392g4hpgvq05arcgiiv93yhzxxyv0fpqj72m";
+    };
+  }
+  {
+    goPackagePath = "github.com/pkg/errors";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pkg/errors";
+      rev = "v0.8.1";
+      sha256 = "0g5qcb4d4fd96midz0zdk8b9kz8xkzwfa8kr1cliqbg8sxsy5vd1";
+    };
+  }
+  {
+    goPackagePath = "github.com/pmezard/go-difflib";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pmezard/go-difflib";
+      rev = "v1.0.0";
+      sha256 = "0c1cn55m4rypmscgf0rrb88pn58j3ysvc2d0432dp3c6fqg6cnzw";
+    };
+  }
+  {
+    goPackagePath = "github.com/satori/go.uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/satori/go.uuid";
+      rev = "36e9d2ebbde5";
+      sha256 = "0nc0ggn0a6bcwdrwinnx3z6889x65c20a2dwja0n8can3xblxs35";
+    };
+  }
+  {
+    goPackagePath = "github.com/stretchr/testify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/stretchr/testify";
+      rev = "87b1dfb5b2fa";
+      sha256 = "1iyfxs3nxdn1fyfqv3gggxcxab66a3m6cmjkhqhcapxm3qvgbrlc";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "fde4db37ae7a";
+      sha256 = "16k4w4pzziq1kln18k5fg01qgk4hpzb5xsm7175kaky6d6gwyhg3";
+    };
+  }
+  {
+    goPackagePath = "gopkg.in/check.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/check.v1";
+      rev = "41f04d3bba15";
+      sha256 = "0vfk9czmlxmp6wndq8k17rhnjxal764mxfhrccza7nwlia760pjy";
+    };
+  }
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "v2.0.0";
+      sha256 = "1w1xid51n8v1mydn2m3vgggw8qgpd5a5sr62snsc77d99fpjsrs0";
+    };
+  }
+]
diff --git a/pkgs/applications/office/rmapi/derivation.nix b/pkgs/applications/office/rmapi/derivation.nix
new file mode 100644
index 000000000000..1f33f0b61158
--- /dev/null
+++ b/pkgs/applications/office/rmapi/derivation.nix
@@ -0,0 +1,24 @@
+{stdenv, buildGoModule}:
+
+let
+in buildGoModule rec {
+  name = "rMAPI";
+
+  goPackagePath = "github.com/juruen/rmapi";
+
+  src = ./.;
+  modSha256 = "1952wjp3d66k0dgkag0hh0zzzrv881q53n5vjj9m72008ni5pchr";
+
+  goDeps = ./deps.nix;
+
+  buildFlags = "--tags release";
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/juruen/rmapi";
+    description = "rMAPI is a Go app that allows you to access the ReMarkable Cloud API programmatically";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d00b878c7816..9d575e0f11d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19206,6 +19206,8 @@ in
 
   rhythmbox = callPackage ../applications/audio/rhythmbox { };
 
+  rmapi = callPackage ../applications/office/rmapi { };
+
   gradio = callPackage ../applications/audio/gradio { };
 
   puddletag = callPackage ../applications/audio/puddletag { };
