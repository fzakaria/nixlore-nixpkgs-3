From: "Kristian Brucaj" <kbrucaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fusee-interface-tk: init at 1.0.0 Add fusee-interface-tk package to applications/misc Added self as maintainer to fusee-interface-tk
Date: Sun, 02 Feb 2020 09:20:57 +0000
Message-ID: <79082.patch.cec9f6e5712d@nixpkgs.nixlore.dev>
In-Reply-To: <79082@nixpkgs.nixlore.dev>
References: <79082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79082/commits/cec9f6e5712d65b8cf6aa32e1582e3d2239b8b5f
X-GitHub-Login: Flameslice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../misc/fusee-interface-tk/default.nix       | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/misc/fusee-interface-tk/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b55f44c1d612..575c833b84f7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3878,6 +3878,12 @@
     githubId = 17659803;
     name = "Matthias Axel Kröll";
   };
+  kristian-brucaj = {
+    email = "kbrucaj@gmail.com";
+    github = "kristian-brucaj";
+    githubId = 8893110;
+    name = "Kristian Brucaj";
+  };
   kristoff3r = {
     email = "k.soeholm@gmail.com";
     github = "kristoff3r";
diff --git a/pkgs/applications/misc/fusee-interface-tk/default.nix b/pkgs/applications/misc/fusee-interface-tk/default.nix
new file mode 100644
index 000000000000..f186d54ee079
--- /dev/null
+++ b/pkgs/applications/misc/fusee-interface-tk/default.nix
@@ -0,0 +1,42 @@
+{ stdenv , fetchFromGitHub , python3 , makeWrapper }: 
+
+let pythonEnv = python3.withPackages(ps: [ ps.tkinter ps.pyusb ]); 
+in stdenv.mkDerivation { 
+
+  pname = "fusee-interface-tk";
+  version = "1.0.0";
+  
+  src = fetchFromGitHub { 
+    owner = "nh-server";
+    repo = "fusee-interfacee-tk";
+    rev = "3053a5ffef8efb5ae3da9666f8f53285c5a904b2";
+    sha256 = "0ycsxv71b5yvkcawxmcnmywxfvn8fdg1lyq71xdw7qrskxv5fgq7";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ pythonEnv ];
+   
+  installPhase = '' 
+    mkdir -p $out/bin
+    
+    # The program isn't just called app, so I'm renaming it based on the repo name 
+    # It also isn't a standard program, so we need to append the shebang to the top
+    echo "#!${pythonEnv.interpreter}" > $out/bin/fusee-launcher-tk.py 
+    cat app.py >> $out/bin/fusee-launcher-tk.py 
+    chmod +x $out/bin/fusee-launcher-tk.py 
+    
+
+    # app.py depends on these to run 
+    cp *.py $out/bin/ 
+    cp intermezzo.bin $out/bin/intermezzo.bin
+  '';
+
+  meta = with stdenv.lib; { 
+    homepage = "https://github.com/nh-server/fusee-interfacee-tk";
+    description = "A tool to send .bin files to a Nintendo Switch in RCM mode";
+    longDescription = "A mod of falquinhos Fusée Launcher for use with Nintendo Homebrew Switch Guide. It also adds the ability to mount SD while in RCM. 
+    Must be run as sudo.";
+    maintainers = [ applications.misc.kristian-brucaj ];
+    license = licenses.gpl2;
+  };
+} 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afad70ae6022..34cbd7655edd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3451,6 +3451,8 @@ in
   fuse-7z-ng = callPackage ../tools/filesystems/fuse-7z-ng { };
 
   fuse-overlayfs = callPackage ../tools/filesystems/fuse-overlayfs {};
+  
+  fusee-interface-tk = callPackage ../applications/misc/fusee-interface-tk { };
 
   fusee-launcher = callPackage ../development/tools/fusee-launcher { };
 
