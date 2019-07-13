From: "EEva (JPotier)" <jpo.contributes.to.nixos@marvid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victor-mono: init at 1.2.1
Date: Sat, 13 Jul 2019 08:01:46 +0000
Message-ID: <64694.patch.5e51a6073e4d@nixpkgs.nixlore.dev>
In-Reply-To: <64694@nixpkgs.nixlore.dev>
References: <64694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64694/commits/5e51a6073e4d00dec18e742451a43912ced6fbf0
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/victor-mono/default.nix | 29 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/fonts/victor-mono/default.nix

diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
new file mode 100644
index 000000000000..d83e412267ac
--- /dev/null
+++ b/pkgs/data/fonts/victor-mono/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchFromGitHub }:
+
+let
+  pname = "victor-mono";
+  version = "1.2.1";
+in fetchFromGitHub {
+  name = "${pname}-${version}";
+
+  owner = "rubjo";
+  repo = pname;
+  rev = "v${version}";
+
+  postFetch = ''
+    tar xf $downloadedFile --strip=1
+    unzip public/VictorMonoAll.zip TTF/\*
+    mkdir -p $out/share/fonts/truetype/${pname}
+    cp TTF/*.ttf $out/share/fonts/truetype/${pname}
+  '';
+
+  sha256 = "0gisjcywmn3kjgwfmzcv8ibxqd126s93id2w0zjly0c7m3ckamh8";
+
+  meta = with lib; {
+    homepage = https://rubjo.github.io/victor-mono;
+    description = "A free programming font with cursive italics and ligatures";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ jpotier ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5e8315b36be..0b6207ca3e4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16811,6 +16811,8 @@ in
 
   vegur = callPackage ../data/fonts/vegur { };
 
+  victor-mono = callPackage ../data/fonts/victor-mono { };
+
   vistafonts = callPackage ../data/fonts/vista-fonts { };
 
   vistafonts-chs = callPackage ../data/fonts/vista-fonts-chs { };
