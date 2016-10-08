From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpstat: init at 1.2.0
Date: Sat, 08 Oct 2016 13:20:11 +0000
Message-ID: <19357.patch.26f75f7d3194@nixpkgs.nixlore.dev>
In-Reply-To: <19357@nixpkgs.nixlore.dev>
References: <19357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19357/commits/26f75f7d3194b8ef237268ae7488bd71ff8154fe
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httpstat/default.nix | 31 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/networking/httpstat/default.nix

diff --git a/pkgs/tools/networking/httpstat/default.nix b/pkgs/tools/networking/httpstat/default.nix
new file mode 100644
index 000000000000..49f71f448051
--- /dev/null
+++ b/pkgs/tools/networking/httpstat/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, curl, python, pythonPackages, ... }:
+
+pythonPackages.buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "httpstat";
+    version = "1.2.0";
+    src = fetchFromGitHub {
+      owner = "reorx";
+      repo = pname;
+      rev = "${version}";
+      sha256 = "1zfbv3fz3g3wwvsgrcyrk2cp7pjhkpf7lmx57ry9b43c62gcd7yh";
+    };
+    doCheck = false;
+    propagatedBuildInputs = [ ];
+    runtimeDeps = [ curl ];
+
+    installPhase = ''
+      mkdir -p $out/${python.sitePackages}/
+      cp httpstat.py $out/${python.sitePackages}/
+      mkdir -p $out/bin
+      ln -s $out/${python.sitePackages}/httpstat.py $out/bin/httpstat
+      chmod +x $out/bin/httpstat
+    '';
+
+    meta = {
+      description = "curl statistics made simple";
+      homepage = https://github.com/reorx/httpstat;
+      license = stdenv.lib.licenses.mit;
+      maintainers = with stdenv.lib.maintainers; [ nequissimus ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bdb0b39c2f5..5ce767385fdc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2095,6 +2095,8 @@ in
 
   httpfs2 = callPackage ../tools/filesystems/httpfs { };
 
+  httpstat = callPackage ../tools/networking/httpstat { };
+
   httptunnel = callPackage ../tools/networking/httptunnel { };
 
   hubicfuse = callPackage ../tools/filesystems/hubicfuse { };
