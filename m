From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ffmpeg-python: init at 0.2.0
Date: Mon, 11 Nov 2019 04:40:20 +0000
Message-ID: <73194.patch.327b6b51cec3@nixpkgs.nixlore.dev>
In-Reply-To: <73194@nixpkgs.nixlore.dev>
References: <73194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73194/commits/327b6b51cec39c9844d542030632bb9d22330458
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpeg-python/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/ffmpeg-python/default.nix

diff --git a/pkgs/development/python-modules/ffmpeg-python/default.nix b/pkgs/development/python-modules/ffmpeg-python/default.nix
new file mode 100644
index 000000000000..263a1a35c139
--- /dev/null
+++ b/pkgs/development/python-modules/ffmpeg-python/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ffmpeg
+, future
+}:
+
+buildPythonPackage rec {
+  pname = "ffmpeg-python";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    sha256 = "09s19kvgc4f0g05z3xjj8w15xcwbabmv3j0i1vppii978srms8k5";
+    inherit pname version;
+  };
+
+  buildInputs = [ future ];
+
+  postFixup = ''
+    substituteInPlace $out/lib/python*/site-packages/ffmpeg/_run.py \
+      --replace "cmd='ffmpeg'" "cmd='${ffmpeg}/bin/ffmpeg'"
+
+    substituteInPlace $out/lib/python*/site-packages/ffmpeg/_probe.py \
+      --replace "cmd='ffprobe'" "cmd='${ffmpeg}/bin/ffprobe'"
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python bindings for FFmpeg - with complex filtering support";
+    homepage = https://github.com/kkroening/ffmpeg-python;
+    license = "apache";
+    maintainers = [ maintainers.nrdxp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9df5646d8eb..120cf1e12c0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -595,6 +595,8 @@ in {
 
   fdint = callPackage ../development/python-modules/fdint { };
 
+  ffmpeg-python = callPackage ../development/python-modules/ffmpeg-python { };
+
   fido2 = callPackage ../development/python-modules/fido2 {  };
 
   filterpy = callPackage ../development/python-modules/filterpy { };
