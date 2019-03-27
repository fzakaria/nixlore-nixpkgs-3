From: "Acyuta" <acyuta108@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cypress: init at 3.2.0
Date: Wed, 27 Mar 2019 03:49:49 +0000
Message-ID: <58423.patch.b1b29661e2d2@nixpkgs.nixlore.dev>
In-Reply-To: <58423@nixpkgs.nixlore.dev>
References: <58423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58423/commits/b1b29661e2d28220a4c562102babb064fba839fc
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/README.md   | 15 +++++++++
 pkgs/development/web/cypress/default.nix | 43 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/web/cypress/README.md
 create mode 100644 pkgs/development/web/cypress/default.nix

diff --git a/pkgs/development/web/cypress/README.md b/pkgs/development/web/cypress/README.md
new file mode 100644
index 000000000000..d3ebf1474559
--- /dev/null
+++ b/pkgs/development/web/cypress/README.md
@@ -0,0 +1,15 @@
+This nix package generates the [Cypress](https://www.cypress.io/) binary compiled and installed by the native npm package found at [npm js repository](https://www.npmjs.com/package/cypress) for other linux distros.
+
+## Installation and usage
+
+The regular installation process ([as instructed here](https://docs.cypress.io/guides/getting-started/installing-cypress.html)) will not work given the nature of Nix packaging system.
+
+Install the nix package `nix-env -iA nixpkgs.cypress` or adding to your nixos config if running NixOS.
+
+Then install cypress npm package and run the binary (Electron app) passing the environment variables:
+
+```
+$ cd path/to/your/app
+$ CYPRESS_INSTALL_BINARY=0 npm i cypress
+$ CYPRESS_RUN_BINARY=~/.nix-profile/bin/Cypress $(npm bin)/cypress open
+```
diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
new file mode 100644
index 000000000000..d6f10e7c8814
--- /dev/null
+++ b/pkgs/development/web/cypress/default.nix
@@ -0,0 +1,43 @@
+{stdenv, fetchurl, autoPatchelfHook, xorg, gtk2, gnome2, nss, alsaLib, udev, unzip}:
+
+stdenv.mkDerivation rec{
+  version = "3.2.0";
+  name = "cypress-${version}";
+  src = fetchurl {
+    url = "https://download.cypress.io/desktop/${version}?platform=linux64";
+    sha256 = "0vz1dv7l10kzaqbsgsbvma531n5pi3vfdnyqpwia5b0m31j6wj0y";
+  };
+
+  # don't remove runtime deps
+  dontPatchELF = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = with xorg; [
+    libXScrnSaver libXdamage libXtst
+  ] ++ [
+    nss gtk2 alsaLib gnome2.GConf unzip
+  ];
+
+  runtimeDependencies = [ udev.lib ];
+
+  unpackCmd = ''
+    unzip $curSrc
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/opt/cypress
+    cp -r * $out/opt/cypress/
+    # Let's create the file binary_state ourselves to make the npm package happy on initial verification.
+    echo '{"verified": true}' > $out/opt/cypress/binary_state.json
+    ln -s $out/opt/cypress/Cypress $out/bin/Cypress
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Fast, easy and reliable testing for anything that runs in a browser.";
+    homepage = https://www.cypress.io;
+    license = licenses.mit;
+    platforms = ["x86_64-linux"];
+    maintainers = with maintainers; [ erosennin tweber acyuta108 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c87be9099e87..4aa8f554c052 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -151,6 +151,8 @@ in
 
   corgi = callPackage ../development/tools/corgi { };
 
+  cypress = callPackage ../development/web/cypress { };
+
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit dhall-nix;
   };
