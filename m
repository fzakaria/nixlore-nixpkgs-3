From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud9: init at 1.0.0-alpha
Date: Mon, 04 Apr 2016 07:21:24 +0000
Message-ID: <14437.patch.6c76578fd83d@nixpkgs.nixlore.dev>
In-Reply-To: <14437@nixpkgs.nixlore.dev>
References: <14437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14437/commits/6c76578fd83dbb47913dac4e4541236abbb8d393
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/cloud9/default.nix | 93 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/servers/cloud9/default.nix

diff --git a/pkgs/servers/cloud9/default.nix b/pkgs/servers/cloud9/default.nix
new file mode 100644
index 000000000000..1a6dc7615753
--- /dev/null
+++ b/pkgs/servers/cloud9/default.nix
@@ -0,0 +1,93 @@
+{ stdenv ? (import <nixpkgs> {}).stdenv
+, lib ? (import <nixpkgs> {}).pkgs.lib
+, pkgs ? (import <nixpkgs> {}).pkgs
+, nodePackages ? (import <nixpkgs> {}).pkgs.nodePackages
+}:
+let
+inherit nodePackages;
+inherit lib;
+inherit pkgs;
+
+nan = nodePackages.buildNodePackage {
+    name = "nan-2.0.5";
+    src = pkgs.fetchFromGitHub {
+      owner = "nodejs";
+      repo = "nan";
+      rev = "v2.0.5";
+      sha256 = "0k32gcrf61i25a34pfhspmm5ih0xp75ni3bhvk774jxvwlg431b2";
+    };
+  };
+
+ptyJS = nodePackages.buildNodePackage {
+    name = "pty.js-0.3.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "chjj";
+      repo = "pty.js";
+      rev = "v0.3.0";
+      sha256 = "06z33na0gqxffsj7wgfnp5k6smb5bwap02w6kn6gqa6d2hfkj81c";
+    };
+
+    buildInputs = nodePackages.nativeDeps."pty.js" or [];
+    deps = [ nodePackages.by-spec."extend"."~1.2.1" nan ];
+    peerDependencies = [];
+  };
+c9install = pkgs.fetchFromGitHub {
+  owner = "c9";
+  repo = "install";
+  rev = "0b06c9fd98e4f48755f1a6a11ba4fab50b72b038";
+  sha256 = "1y1b6x6k4n06facqjycds5riziz4dl3zb2kc4ddi3hqhc8mlr49m";
+};
+
+in stdenv.mkDerivation rec {
+  name = "cloud9-${version}";
+  version = "1.0.0";
+  src = pkgs.fetchFromGitHub {
+    owner = "c9";
+    repo = "core";
+    rev = "40854a89b738dd5691fba2dc6dde22ae656d694b";
+    sha256 = "0xb2dnjgc7rqm2ygnbij6izaq83hlyjqg0jqigkp9gc50whacjl9";
+  };
+  configurePhase = ''
+    mkdir -p $out
+    mkdir -p $out/bin
+    cp $src/* $out -R
+    cd $out
+    export HOME=$PWD
+    substituteInPlace ./scripts/install-sdk.sh \
+      --replace "\"\$NPM\" install" "\"\$NPM\" install --prefix=$out" \
+      --replace 'updateCore || true' '# removed' \
+      --replace 'installGlobalDeps\n' '# removed' \
+      --replace "$DOWNLOAD $URL/master/install.sh | bash" "./install.sh" \
+      --replace 'export C9_DIR="$HOME"/.c9' 'export C9_DIR=$out' \
+      --replace '`which npm`' 'false'
+    cp ${c9install}/install.sh $out/install.sh
+    substituteInPlace ./install.sh \
+      --replace "\"\$NPM\" install" "\"\$NPM\" install --prefix=$out" \
+      --replace 'C9_DIR=$HOME/.c9' 'C9_DIR=$out;'
+    mkdir -p $out/c9
+    git init
+    git config remote.origin.url https://github.com/c9/core
+    git add --all
+    git commit -m "Inital commit"
+      '';
+  buildPhase =''
+    cd $out
+    ls -al
+    echo $PATH
+    chmod +w plugins
+    chmod +w node_modules
+    ln -s ${nodePackages.extend}/lib/node_modules/extend/ node_modules/extend
+    ln -s ${ptyJS}/lib/node_modules/pty.js/ node_modules/pty.js
+    ln -s node_modules/pty.js/build/Release/pty.node $out/bin/pty.node
+    ln -s ${nan}/lib/node_modules/nan/ node_modules/nan[
+    # npm install -g --prefix=$out 
+    # npm install --prefix=$out https://github.com/c9/nak/tarball/c9
+    ./scripts/install-sdk.sh # totally impure!, 64 packages to add
+    '';
+  propogatedBuildInputs = with nodePackages; [ 
+        extend ptyJS nan optimist async pkgs.nodejs pkgs.tmux pkgs.wget pkgs.git pkgs.python
+      ];
+  buildInputs = with nodePackages; [ 
+        extend ptyJS nan optimist async pkgs.nodejs pkgs.tmux pkgs.wget pkgs.git pkgs.python
+      ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfaf8819af16..58dcf7f25a1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1116,6 +1116,8 @@ in
 
   cloud-utils = callPackage ../tools/misc/cloud-utils { };
 
+  cloud9 = callPackage ../servers/cloud9 { };
+
   compass = callPackage ../development/tools/compass { };
 
   convmv = callPackage ../tools/misc/convmv { };
