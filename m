From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neteria: init at 1.0.3.160123.05
Date: Wed, 16 Oct 2019 20:54:09 +0000
Message-ID: <71256.patch.70e51d9d5913@nixpkgs.nixlore.dev>
In-Reply-To: <71256@nixpkgs.nixlore.dev>
References: <71256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71256/commits/70e51d9d5913695bc1c4027f0ffc1bf98fe3934e
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neteria/default.nix        | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/neteria/default.nix

diff --git a/pkgs/development/python-modules/neteria/default.nix b/pkgs/development/python-modules/neteria/default.nix
new file mode 100644
index 000000000000..15df60c92d8f
--- /dev/null
+++ b/pkgs/development/python-modules/neteria/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchFromGitHub, rsa }:
+
+buildPythonPackage rec {
+  pname = "neteria";
+  version = "1.0.3.160123.05";
+
+  src = fetchFromGitHub {
+    owner = "ShadowBlip";
+    repo = "Neteria";
+    rev = "1a8c976eb2beeca0a5a272a34ac58b2c114495a4";
+    sha256 = "1c2fa0d4k2n3b88ac8awajqnfbar2y77zhsxa3wg0hix8lgkmgz3";
+  };
+
+  propagatedBuildInputs = [ rsa ];
+
+  meta = {
+    homepage = "https://github.com/ShadowBlip/Neteria";
+    description = "Open source game networking framework for Python";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ geistesk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e02241d3042..e5293a3a25d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2613,6 +2613,8 @@ in {
 
   netdisco = callPackage ../development/python-modules/netdisco { };
 
+  neteria = callPackage ../development/python-modules/neteria { };
+
   Nikola = callPackage ../development/python-modules/Nikola { };
 
   nmigen = callPackage ../development/python-modules/nmigen { };
