From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] cri-tools: nixpkgs-fmt
Date: Tue, 04 Jun 2019 20:54:35 +0000
Message-ID: <62701.patch.786bfe0c277e@nixpkgs.nixlore.dev>
In-Reply-To: <62701@nixpkgs.nixlore.dev>
References: <62701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62701/commits/786bfe0c277e73149f41b040f6da621a11cf1e29
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/cri-tools/default.nix      | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/virtualization/cri-tools/default.nix b/pkgs/tools/virtualization/cri-tools/default.nix
index dc1dd6d2fee7..1435fd2bde0e 100644
--- a/pkgs/tools/virtualization/cri-tools/default.nix
+++ b/pkgs/tools/virtualization/cri-tools/default.nix
@@ -4,20 +4,20 @@ buildGoPackage
 rec {
   pname = "cri-tools";
   version = "1.14.0";
-    src = fetchFromGitHub {
-      owner = "kubernetes-incubator";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "0v5i7shbn7b6av1d2z6r5czyjdll9i7xim9975lpnz1136xb6li7";
-    };
+  src = fetchFromGitHub {
+    owner = "kubernetes-incubator";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0v5i7shbn7b6av1d2z6r5czyjdll9i7xim9975lpnz1136xb6li7";
+  };
 
-    goPackagePath = "github.com/kubernetes-incubator/cri-tools";
-    subPackages = [ "cmd/crictl" "cmd/critest" ];
+  goPackagePath = "github.com/kubernetes-incubator/cri-tools";
+  subPackages = [ "cmd/crictl" "cmd/critest" ];
 
-    meta = {
-      description = "CLI and validation tools for Kubelet Container Runtime Interface (CRI)";
-      homepage = https://github.com/kubernetes-sigs/cri-tools;
-      license = lib.licenses.asl20;
-    };
-  }
+  meta = {
+    description = "CLI and validation tools for Kubelet Container Runtime Interface (CRI)";
+    homepage = https://github.com/kubernetes-sigs/cri-tools;
+    license = lib.licenses.asl20;
+  };
+}
 
