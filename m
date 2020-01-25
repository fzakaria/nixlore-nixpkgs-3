From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.amdgpu-fan: init at 0.0.6
Date: Sat, 25 Jan 2020 16:40:06 +0000
Message-ID: <78474.patch.464f70750480@nixpkgs.nixlore.dev>
In-Reply-To: <78474@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474/commits/464f70750480f7ac047ea955d77c198b23341af3
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amdgpu-fan/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/amdgpu-fan/default.nix

diff --git a/pkgs/development/python-modules/amdgpu-fan/default.nix b/pkgs/development/python-modules/amdgpu-fan/default.nix
new file mode 100644
index 000000000000..7ddce4a08453
--- /dev/null
+++ b/pkgs/development/python-modules/amdgpu-fan/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub, numpy, pyyaml, setuptools }:
+
+buildPythonPackage rec {
+  pname = "amdgpu-fan";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "chestm007";
+    repo = pname;
+    rev = version;
+    sha512 = "33bqbg6hp4y0pa5nc4jwk4dfsip48p14kdd3jvbww5bf4wn4z3acqzzcrszrx1yc5gmn3744hg49a1fv67mqncn3nl9kp6hmlnwv0lb";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [ numpy pyyaml ];
+  buildInputs = [ setuptools ];
+
+  postPatch = ''
+    substituteInPlace setup.py --replace 'PROJECTVERSION' '${version}'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Python controller for amdgpu fan";
+    homepage = "https://github.com/chestm007/amdgpu-fan";
+    maintainers = with maintainers; [ grburst ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0679f2ddd73b..f897b5152ca0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -764,6 +764,8 @@ in
 
   alttab = callPackage ../tools/X11/alttab { };
 
+  amdgpu-fan = with python3Packages; toPythonApplication amdgpu-fan;
+
   amule = callPackage ../tools/networking/p2p/amule { };
 
   amuleDaemon = appendToName "daemon" (amule.override {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 677973d1a618..060f57f6346d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -147,6 +147,8 @@ in {
 
   alerta-server = callPackage ../development/python-modules/alerta-server { };
 
+  amdgpu-fan = callPackage ../development/python-modules/amdgpu-fan { };
+
   androguard = callPackage ../development/python-modules/androguard { };
 
   phonenumbers = callPackage ../development/python-modules/phonenumbers { };
