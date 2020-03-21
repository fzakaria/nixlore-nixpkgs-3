From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] filesender: init at 2.15
Date: Sat, 21 Mar 2020 13:19:49 +0000
Message-ID: <83077.patch.4846dec7e9e6@nixpkgs.nixlore.dev>
In-Reply-To: <83077@nixpkgs.nixlore.dev>
References: <83077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83077/commits/4846dec7e9e6b5487cdf538fe7354f9e0c4b65e8
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/filesender/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/filesender/default.nix

diff --git a/pkgs/servers/filesender/default.nix b/pkgs/servers/filesender/default.nix
new file mode 100644
index 000000000000..34b06ae26c2d
--- /dev/null
+++ b/pkgs/servers/filesender/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "filesender";
+  version = "2.15";
+
+  src = fetchFromGitHub {
+    owner = "filesender";
+    repo = pname;
+    rev = "master-filesender-${version}";
+    sha256 = "0b53rv5i44cqc94im15ampigj9s5p0i3yzq7gqxkxfw6d5l688bp";
+  };
+
+  installPhase = ''
+    mkdir -p $out/
+    cp -R . $out/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Web application for sending large files to other users";
+    homepage = "https://filesender.org/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jluttine ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57830fcea6f4..030ae4fd9b23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15370,6 +15370,8 @@ in
 
   felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
 
+  filesender = callPackage ../servers/filesender { };
+
   fingerd_bsd = callPackage ../servers/fingerd/bsd-fingerd { };
 
   firebird = callPackage ../servers/firebird { icu = null; /*stdenv = gcc5Stdenv;*/ };
