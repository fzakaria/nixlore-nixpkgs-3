From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] gophernotes: init at 1.0.0-RC1
Date: Mon, 05 Nov 2018 22:54:45 +0000
Message-ID: <49807.patch.8acfc9e789a2@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807/commits/8acfc9e789a205018ee6775ad3aa88920bc459a0
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/gophernotes/default.nix      | 42 ++++++++++++++++
 .../science/misc/gophernotes/deps.nix         | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/applications/science/misc/gophernotes/default.nix
 create mode 100644 pkgs/applications/science/misc/gophernotes/deps.nix

diff --git a/pkgs/applications/science/misc/gophernotes/default.nix b/pkgs/applications/science/misc/gophernotes/default.nix
new file mode 100644
index 000000000000..1edf638492db
--- /dev/null
+++ b/pkgs/applications/science/misc/gophernotes/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, buildGoPackage
+, fetchFromGitHub
+, pkgconfig
+, zeromq
+, writeText
+}:
+
+buildGoPackage rec {
+  name = "gophernotes-${version}";
+  # necissary for jupyterlab support
+  # https://github.com/gopherdata/gophernotes/issues/99
+  version = "unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd";
+  goPackagePath = "github.com/gopherdata/gophernotes";
+
+  src = fetchFromGitHub {
+    owner = "gopherdata";
+    repo = "gophernotes";
+    rev = "b58dd906c43c1ef0b5976b150872c79f82daafcd";
+    sha256 = "1pqa0mjrgbzbrp1zvcl2p4rvb4a5b7mr4k1rdf82rs2h1qkak1d7";
+  };
+
+  buildInputs = [ pkgconfig zeromq ];
+
+  goDeps = ./deps.nix;
+
+  # install kernel manually
+  postInstall = ''
+    mkdir -p $bin/share/jupyter/kernels/gophernotes/
+    cp $src/kernel/* $bin/share/jupyter/kernels/gophernotes/
+    sed -i "s+gophernotes+$bin/bin/gophernotes+" $bin/share/jupyter/kernels/gophernotes/kernel.json
+    cat $bin/share/jupyter/kernels/gophernotes/kernel.json
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/gopherdata/gophernotes;
+    description = "The Go kernel for Jupyter notebooks and nteract";
+    license = licenses.mit;
+    maintainers = [ maintainers.costrouc ];
+  };
+
+}
diff --git a/pkgs/applications/science/misc/gophernotes/deps.nix b/pkgs/applications/science/misc/gophernotes/deps.nix
new file mode 100644
index 000000000000..c7b7cfa4ea45
--- /dev/null
+++ b/pkgs/applications/science/misc/gophernotes/deps.nix
@@ -0,0 +1,48 @@
+# file generated from Gopkg.lock using dep2nix (https://github.com/nixcloud/dep2nix)
+[
+  {
+    goPackagePath  = "github.com/cosmos72/gomacro";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cosmos72/gomacro";
+      rev =  "515faf9893ffc98ff66aab992cefbd8065aab308";
+      sha256 = "0p5fr4rmkma20a0f2vdgigf3gs20x1m6fygx9jmn3adv2pb7n6gq";
+    };
+  }
+  {
+    goPackagePath  = "github.com/mattn/go-runewidth";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-runewidth";
+      rev =  "9e777a8366cce605130a531d2cd6363d07ad7317";
+      sha256 = "0vkrfrz3fzn5n6ix4k8s0cg0b448459sldq8bp4riavsxm932jzb";
+    };
+  }
+  {
+    goPackagePath  = "github.com/pebbe/zmq4";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pebbe/zmq4";
+      rev =  "90d69e412a09549f2e90bac70fbb449081f1e5c1";
+      sha256 = "169yk7547r471hy7ghl4lg1dj9nswrmfg5cim8i2hy3qlybn93rl";
+    };
+  }
+  {
+    goPackagePath  = "github.com/peterh/liner";
+    fetch = {
+      type = "git";
+      url = "https://github.com/peterh/liner";
+      rev =  "80ce870644db1b043e8dc2cf836bde5c347e2701";
+      sha256 = "0zmgwfbjasdhwrl22w4b0l2ryb10q05yns38mlzpqkpdqjdpflw8";
+    };
+  }
+  {
+    goPackagePath  = "github.com/satori/go.uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/satori/go.uuid";
+      rev =  "36e9d2ebbde5e3f13ab2e25625fd453271d6522e";
+      sha256 = "0nc0ggn0a6bcwdrwinnx3z6889x65c20a2dwja0n8can3xblxs35";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab1d03a2d558..49612db17969 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16800,6 +16800,8 @@ with pkgs;
 
   gopherclient = libsForQt5.callPackage ../applications/networking/gopher/gopherclient { };
 
+  gophernotes = callPackage ../applications/science/misc/gophernotes { };
+
   goxel = callPackage ../applications/graphics/goxel { };
 
   gpa = callPackage ../applications/misc/gpa { };
