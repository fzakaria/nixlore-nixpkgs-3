From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] electron-packager: init at 14.0.6
Date: Tue, 24 Sep 2019 22:43:36 +0000
Message-ID: <69393.patch.2ed8d501a0f6@nixpkgs.nixlore.dev>
In-Reply-To: <69393@nixpkgs.nixlore.dev>
References: <69393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69393/commits/2ed8d501a0f6bbe4989853f8e884177e9e0ada54
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/electron-packager/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/tools/electron-packager/default.nix

diff --git a/pkgs/development/tools/electron-packager/default.nix b/pkgs/development/tools/electron-packager/default.nix
new file mode 100644
index 000000000000..3d4bc363c6f4
--- /dev/null
+++ b/pkgs/development/tools/electron-packager/default.nix
@@ -0,0 +1,54 @@
+{ stdenv, nodePackages, electron, nodejs }:
+
+stdenv.mkDerivation rec {
+  name = "electron-packager";
+  version = "14.0.6";
+  src = nodePackages."electron-packager-v${version}";
+
+  buildInputs = [ electron nodejs ];
+
+  buildPhase = ''
+    # glue the version from nix's electron to electron-packager
+    substituteInPlace ./lib/node_modules/electron-packager/src/infer.js \
+      --replace "getVersion (opts, electronProp) {" \
+                "getVersion (opts, electronProp) { \
+                  opts.electronVersion = '${electron.version}'; \
+                  return null;"
+
+    # don't download, just copy over the electron distribution
+    substituteInPlace ./lib/node_modules/electron-packager/src/index.js \
+      --replace "const zipPath = await download.downloadElectronZip(downloadOpts)" \
+                "const zipPath = '${electron}/lib/electron';" \
+      --replace "await unzip(zipPath, buildDir)" \
+                "await fs.copy(zipPath, buildDir)"
+
+    # fallback to $tmp if tmpdir is not specifically provided
+    substituteInPlace ./lib/node_modules/electron-packager/src/common.js \
+      --replace 'opts.tmpdir || os.tmpdir()' \
+                'process.env.TMP || opts.tmpdir || os.tmpdir()'
+
+    # prevent EACCES: permission denied
+    substituteInPlace ./lib/node_modules/electron-packager/src/platform.js \
+      --replace "await this.removeDefaultApp()" "" \
+      --replace "await fs.copy(this.opts.dir, this.originalResourcesAppDir" \
+                "await fs.chmod( path.dirname(this.originalResourcesAppDir), \
+                                 parseInt('755', 8)); \
+                 await fs.ensureDir(this.originalResourcesAppDir);
+                 await fs.copy(this.opts.dir, this.originalResourcesAppDir"
+    '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r ./lib $out
+    ln -s  $out/lib/node_modules/electron-packager/bin/electron-packager.js \
+           $out/bin/electron-packager
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/oracle/graal;
+    description = "Customize and package your Electron app with OS-specific bundles via JS or CLI";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ hlolli ];
+    platforms = [ electron.meta.platforms ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 336408961b67..4df8a026633b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9168,6 +9168,8 @@ in
   electron_3 = callPackage ../development/tools/electron/3.x.nix { };
   electron = electron_4;
 
+  electron-packager = callPackage ../development/tools/electron-packager { };
+
   autobuild = callPackage ../development/tools/misc/autobuild { };
 
   autoconf = callPackage ../development/tools/misc/autoconf { };
