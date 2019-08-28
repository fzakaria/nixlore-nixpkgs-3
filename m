From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.mini-amf: init at 0.9.1
Date: Wed, 28 Aug 2019 21:22:38 +0000
Message-ID: <67656.patch.c7c58b1d048a@nixpkgs.nixlore.dev>
In-Reply-To: <67656@nixpkgs.nixlore.dev>
References: <67656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67656/commits/c7c58b1d048ac1f9ac8b2fe5969f9bfac6fa3262
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mini-amf/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/mini-amf/default.nix

diff --git a/pkgs/development/python-modules/mini-amf/default.nix b/pkgs/development/python-modules/mini-amf/default.nix
new file mode 100644
index 000000000000..edb06a415f76
--- /dev/null
+++ b/pkgs/development/python-modules/mini-amf/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+, six
+, defusedxml
+}:
+
+buildPythonPackage rec {
+  pname = "mini-amf";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "zackw";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1jirg4wnwx8yr65adhbiig0laspiqvplqd180dgpnabj89c72p0m";
+  };
+
+  propagatedBuildInputs = [ defusedxml six ];
+
+  meta = with lib; {
+    description = "Minimal AMF encoder and decoder for Python";
+    homepage = "https://github.com/zackw/mini-amf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8dca7c924b7..250f6660de6a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -723,6 +723,8 @@ in {
 
   maxminddb = callPackage ../development/python-modules/maxminddb { };
 
+  mini-amf = callPackage ../development/python-modules/mini-amf { };
+
   mininet-python = (toPythonModule (pkgs.mininet.override{ inherit python; })).py;
 
   mkl-service = callPackage ../development/python-modules/mkl-service { };
