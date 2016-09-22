From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Manage your C14 Online Cold Storage from CLI
Date: Thu, 22 Sep 2016 19:17:00 +0000
Message-ID: <18845.patch.0985027d5e60@nixpkgs.nixlore.dev>
In-Reply-To: <18845@nixpkgs.nixlore.dev>
References: <18845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18845/commits/0985027d5e60ac6daff2ee468c7238ab7e2a81ae
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/c14/default.nix | 18 ++++++
 pkgs/applications/networking/c14/deps.nix    | 65 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/networking/c14/default.nix
 create mode 100644 pkgs/applications/networking/c14/deps.nix

diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
new file mode 100644
index 000000000000..6964a93d4b32
--- /dev/null
+++ b/pkgs/applications/networking/c14/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
+
+buildGoPackage rec {
+  name = "c14-cli-${version}";
+  version = "20160909-${stdenv.lib.strings.substring 0 7 rev}";
+  rev = "e7c7c3cb214fd06df63530a4e861210e7a0a1b6c";
+
+  goPackagePath = "github.com/online-net/c14-cli";
+  subPackages = [ "cmd/c14" ];
+  
+  src = fetchgit {
+    inherit rev;
+    url = "https://github.com/online-net/c14-cli";
+    sha256 = "1k53lii2c04j8cy1bnyfvckl9fglprxp75cmbg15lrp9iic2w22a";
+  };
+
+  goDeps = ./deps.nix;
+}
diff --git a/pkgs/applications/networking/c14/deps.nix b/pkgs/applications/networking/c14/deps.nix
new file mode 100644
index 000000000000..60b6b7384387
--- /dev/null
+++ b/pkgs/applications/networking/c14/deps.nix
@@ -0,0 +1,65 @@
+[
+  {
+    goPackagePath = "github.com/davecgh/go-spew";
+    fetch = {
+      type = "git";
+      url = "https://github.com/davecgh/go-spew";
+      rev = "6d212800a42e8ab5c146b8ace3490ee17e5225f9";
+      sha256 = "01i0n1s4j7khb7n6mz2wymniz37q0vbzkgfv7rbi6p9hpg227q93";
+    };
+  }
+  {
+    goPackagePath = "github.com/fatih/color";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/color";
+      rev = "87d4004f2ab62d0d255e0a38f1680aa534549fe3";
+      sha256 = "0d51avdl4z38f7jd8qmzrzyh4gxkcjpxd0vvma9zfqhmqy15jqhb";
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-colorable";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-colorable";
+      rev = "ed8eb9e318d7a84ce5915b495b7d35e0cfe7b5a8";
+      sha256 = "034fhyqmiqmn0v9gdbdmm0ca5d0pki2q1ch1rd34p9kh9574mjyq";
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-isatty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-isatty";
+      rev = "66b8e73f3f5cda9f96b69efd03dd3d7fc4a5cdb8";
+      sha256 = "17lf13ndnai9a6dlmykqkdyzf1z04q7kffs0l7kvd78wpv3l6rm5";
+    };
+  }
+  {
+    goPackagePath = "github.com/online-net/c14-cli";
+    fetch = {
+      type = "git";
+      url = "https://github.com/online-net/c14-cli";
+      rev = "e7c7c3cb214fd06df63530a4e861210e7a0a1b6c";
+      sha256 = "1k53lii2c04j8cy1bnyfvckl9fglprxp75cmbg15lrp9iic2w22a";
+    };
+  }
+  {
+    goPackagePath = "github.com/pmezard/go-difflib";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pmezard/go-difflib";
+      rev = "792786c7400a136282c1664665ae0a8db921c6c2";
+      sha256 = "0c1cn55m4rypmscgf0rrb88pn58j3ysvc2d0432dp3c6fqg6cnzw";
+    };
+  }
+  {
+    goPackagePath = "github.com/stretchr/testify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/stretchr/testify";
+      rev = "d77da356e56a7428ad25149ca77381849a6a5232";
+      sha256 = "11id286pkzyswxcx2xz6185fzh0nz6yzkk055dd6z02gvinl6pqa";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a36b01f1324c..947f8a8c423e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1197,6 +1197,8 @@ in
 
   biosdevname = callPackage ../tools/networking/biosdevname { };
 
+  c14 = callPackage ../applications/networking/c14 { };
+  
   checkbashisms = callPackage ../development/tools/misc/checkbashisms { };
 
   clamav = callPackage ../tools/security/clamav { };
