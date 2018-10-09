From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rmount: init at 1.0.1
Date: Tue, 09 Oct 2018 20:27:26 +0000
Message-ID: <48120.patch.afa61e6bf0d8@nixpkgs.nixlore.dev>
In-Reply-To: <48120@nixpkgs.nixlore.dev>
References: <48120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48120/commits/afa61e6bf0d847b85a7738caeb8a713c6e621941
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  5 ++++
 pkgs/tools/filesystems/rmount/default.nix | 35 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  3 ++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/filesystems/rmount/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 737431effaca..c887d595a7d4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2349,6 +2349,11 @@
     github = "listx";
     name = "Linus Arver";
   };
+  luis = {
+      email = "luis.nixos@gmail.com";
+      github = "Luis-Hebendanz";
+      name = "Luis Hebendanz";
+  };
   lluchs = {
     email = "lukas.werling@gmail.com";
     github = "lluchs";
diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
new file mode 100644
index 000000000000..3fc1500b93ca
--- /dev/null
+++ b/pkgs/tools/filesystems/rmount/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, nmap, jq, cifs-utils, sshfs, fetchFromGitHub, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name    = "rmount-${version}";
+  version = "1.0.1";
+  rev = "v${version}";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner="Luis-Hebendanz";
+    repo="rmount";
+    sha256 = "1wjmfvbsq3126z51f2ivj85cjmkrzdm2acqsiyqs57qga2g6w5p9";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man1
+    cp ${src}/rmount.man $out/share/man/man1/rmount.1
+    cp ${src}/rmount.bash $out/bin/rmount
+    cp ${src}/config.json $out/share/config.json
+    chmod +x $out/bin/rmount
+
+    wrapProgram $out/bin/rmount --prefix PATH : ${stdenv.lib.makeBinPath [ nmap jq cifs-utils sshfs ]}
+  '';
+
+  meta = {
+      homepage = "https://github.com/Luis-Hebendanz/rmount";
+      description = "Remote mount utility which parses a json file";
+      license = stdenv.lib.licenses.mit;
+      maintainers = [ stdenv.lib.maintainers.luis ];
+      platforms = stdenv.lib.platforms.linux;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c403077dbb9b..a152d81f24b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22598,5 +22598,8 @@ with pkgs;
     python = python27;
   };
 
+
+  rmount = callPackage ../tools/filesystems/rmount {};
+
   tsung = callPackage ../applications/networking/tsung {};
 }
