From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-fish: init at 6
Date: Sat, 23 Jun 2018 19:53:46 +0000
Message-ID: <42458.patch.4dd34f34ff53@nixpkgs.nixlore.dev>
In-Reply-To: <42458@nixpkgs.nixlore.dev>
References: <42458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42458/commits/4dd34f34ff53241a23f79eb5be19d9e61c5aa989
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  7 +++-
 pkgs/shells/fish/oh-my-fish/default.nix | 52 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 3 files changed, 60 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/shells/fish/oh-my-fish/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 246a6d06cec2..6e99f48c7e01 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -571,7 +571,7 @@
     email = "brandon.barker@gmail.com";
     github = "bbarker";
     name = "Brandon Elam Barker";
-  };  
+  };
   bcarrell = {
     email = "brandoncarrell@gmail.com";
     github = "bcarrell";
@@ -3960,6 +3960,11 @@
     github = "twey";
     name = "James ‘Twey’ Kay";
   };
+  tycho01 = {
+    email = "tychogrouwstra@gmail.com";
+    github = "tycho01";
+    name = "Tycho Grouwstra";
+  };
   typetetris = {
     email = "ericwolf42@mail.com";
     github = "typetetris";
diff --git a/pkgs/shells/fish/oh-my-fish/default.nix b/pkgs/shells/fish/oh-my-fish/default.nix
new file mode 100644
index 000000000000..3b251433f9d8
--- /dev/null
+++ b/pkgs/shells/fish/oh-my-fish/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchFromGitHub, fish }:
+
+stdenv.mkDerivation rec {
+  version = "6";
+  name = "oh-my-fish-${version}";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "oh-my-fish";
+    rev = "v${version}";
+    sha256 = "1fb8827hm1fngydnh3qkww7dy2p0sdzcvn0hzpg8czhazrl72kls";
+  };
+
+  buildInputs = [ fish ];
+
+  installPhase = ''
+  outdir=$out/share/oh-my-fish
+  mkdir -p $outdir
+  cp -r $src/* $outdir
+  '';
+
+  meta = with stdenv.lib; {
+  description     = "The Fishshell Framework";
+  longDescription = ''
+  Oh My Fish provides core infrastructure to allow you to install
+  packages which extend or modify the look of your shell.
+  It's fast, extensible and easy to use.
+
+  To copy the Oh My Fish configuration to your home directory, run:
+
+    # make directories
+    $ mkdir -p ~/.config/omf
+    $ mkdir -p ~/.config/fish/conf.d
+
+    $ cd ~/.config/omf && echo "stable" > channel && echo "default" > theme && echo "theme default" > bundle
+
+    # set fish file
+    $ cat > ~/.config/fish/conf.d/omf.fish <<EOF
+    # Path to Oh My Fish install.
+    set -gx OMF_PATH "$(nix-env -q --out-path oh-my-fish | cut -d' ' -f3)/share/oh-my-fish"
+    # Load Oh My Fish configuration.
+    source \$OMF_PATH/init.fish
+    >EOF
+
+    $ fish -c "omf install"
+  '';
+  homepage        = "https://github.com/oh-my-fish/oh-my-fish";
+  license         = licenses.mit;
+  platforms       = platforms.all;
+  maintainers     = with maintainers; [ tycho01 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e66fa339ef3c..673dfccd3384 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4163,6 +4163,8 @@ with pkgs;
 
   offlineimap = callPackage ../tools/networking/offlineimap { };
 
+  oh-my-fish = callPackage ../shells/fish/oh-my-fish { };
+
   oh-my-zsh = callPackage ../shells/zsh/oh-my-zsh { };
 
   ola = callPackage ../applications/misc/ola { };
