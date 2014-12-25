From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] New python package: percol-0.0.7
Date: Thu, 25 Dec 2014 11:31:50 +0000
Message-ID: <5467.patch.ab3fec365e32@nixpkgs.nixlore.dev>
In-Reply-To: <5467@nixpkgs.nixlore.dev>
References: <5467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5467/commits/ab3fec365e32513ae385467c7cb64310348aea6f
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ec3b6430dda..7fec3d004842 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6633,6 +6633,25 @@ let
     };
   };
 
+  percol = buildPythonPackage rec {
+    name = "percol-${version}";
+    version = "0.0.7";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/percol/${name}.tar.gz";
+      sha256 = "01444z62clvx9rms9aiqx47s0fbvsfgbp6hlfff344xl7kc4l2gj";
+    };
+
+    propagatedBuildInputs = with self; [ modules.curses ];
+
+    meta = {
+      homepage = https://github.com/mooz/percol;
+      description = "Adds flavor of interactive filtering to the traditional pipe concept of shell";
+      license = licenses.mit;
+      maintainers = with stdenv.lib.maintainers; [ koral ];
+    };
+  };
+
 
   pexpect = buildPythonPackage {
     name = "pexpect-2.3";
