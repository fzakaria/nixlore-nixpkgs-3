From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] entrypoints example
Date: Sun, 04 Dec 2016 11:07:11 +0000
Message-ID: <20894.patch.d228d528707d@nixpkgs.nixlore.dev>
In-Reply-To: <20894@nixpkgs.nixlore.dev>
References: <20894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20894/commits/d228d528707d87e52e803b212dd595619a863aa8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 122042072755..dfe5a8841eea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6564,6 +6564,21 @@ in {
     propagatedBuildInputs = with self; [ configparser ];
   };
 
+  entrypoints_flit = buildPythonPackage rec {
+    pname = "entrypoints";
+    version = "0.2.2";
+    name = "${pname}-${version}";
+    format = "flit";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "takluyver";
+      repo = pname;
+      rev = version;
+      sha256 = "1asi3xfym1g9z24p9ivzyp4smnl600w8hghlv5dziabj6csj8s1h";
+    };
+    propagatedBuildInputs = with self; [ configparser ];
+  };
+
   etcd = buildPythonPackage rec {
     name = "etcd-${version}";
     version = "2.0.8";
