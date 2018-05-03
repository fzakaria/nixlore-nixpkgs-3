From: "jD91mZM2" <me@krake.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z: init at 1.11
Date: Thu, 03 May 2018 14:48:49 +0000
Message-ID: <39930.patch.88437b54d924@nixpkgs.nixlore.dev>
In-Reply-To: <39930@nixpkgs.nixlore.dev>
References: <39930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39930/commits/88437b54d9240be7e4e32733b0d640ca12b1f530
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  5 +++++
 pkgs/tools/misc/z/default.nix   | 34 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/misc/z/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4b584e6a1151..9369a76688cb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1740,6 +1740,11 @@
     github = "jdagilliland";
     name = "Jason Gilliland";
   };
+  jD91mZM2 = {
+    email = "me@krake.one";
+    github = "jD91mZM2";
+    name = "jD91mZM2";
+  };
   jefdaj = {
     email = "jefdaj@gmail.com";
     github = "jefdaj";
diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
new file mode 100644
index 000000000000..4bd7aed8fa22
--- /dev/null
+++ b/pkgs/tools/misc/z/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "z-${version}";
+  version = "1.11";
+
+  src = fetchFromGitHub {
+    owner = "rupa";
+    repo = "z";
+    rev = "v${version}";
+    sha256 = "13zbgkj6y0qhvn5jpkrqbd4jjxjr789k228iwma5hjfh1nx7ghyb";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm 644 z.sh "$out/share/z.sh"
+    install -Dm 644 z.1 "$out/share/man/man1/z.1"
+
+    mkdir "$out/bin"
+    cat > "$out/bin/z-share" <<EOF
+      #!/bin/sh
+      echo "$out/share/z.sh"
+    EOF
+    chmod +x "$out/bin/z-share"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tracks your most used directories, based on 'frecency'";
+    homepage = https://github.com/rupa/z;
+    license = licenses.wtfpl;
+    maintainers = with maintainers; [ marsam jD91mZM2 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1c4e2e09a84..bba2ba6d19cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5811,6 +5811,8 @@ with pkgs;
 
   you-get = python3Packages.callPackage ../tools/misc/you-get { };
 
+  z = callPackage ../tools/misc/z {};
+
   zbackup = callPackage ../tools/backup/zbackup {};
 
   zbar = callPackage ../tools/graphics/zbar { };
