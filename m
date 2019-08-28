From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: init at 3.5.0
Date: Wed, 28 Aug 2019 10:24:39 +0000
Message-ID: <67615.patch.b3d8ba1f01d6@nixpkgs.nixlore.dev>
In-Reply-To: <67615@nixpkgs.nixlore.dev>
References: <67615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67615/commits/b3d8ba1f01d6cebb03890940d86154ee0ef77aff
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gomplate/default.nix | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/gomplate/default.nix

diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
new file mode 100644
index 000000000000..c3e90b7bb845
--- /dev/null
+++ b/pkgs/development/tools/gomplate/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  pname = "gomplate";
+  version = "3.5.0";
+
+  # Git revision as defined here:
+  # https://github.com/hairyhenderson/gomplate/blob/eb2dbf65167e8bef7b62615c30431d75adc4e4b6/Makefile#L13
+  rev = "fd00d0ff";
+
+  src = fetchFromGitHub {
+     owner = "hairyhenderson";
+     repo = pname;
+     rev = "v${version}";
+     sha256 = "0q3fssgwn7p95pn4nh5qajssrc55jqf5gwq6cpirfim0c339pl95";
+   };
+
+  preBuild = ''
+    export buildFlagsArray+=(
+      "-ldflags=
+        -w -s
+        -X ${goPackagePath}/version.Version=${version}
+        -X ${goPackagePath}/version.GitCommit=${rev}")
+  '';
+
+  goPackagePath = "github.com/hairyhenderson/gomplate";
+  subPackages = [ "cmd/gomplate" ];
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A flexible commandline tool for template rendering. Supports lots of local and remote datasources";
+    homepage = https://gomplate.ca/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ jlesquembre ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25a2e16cf468..c109386418b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16177,6 +16177,8 @@ in
 
   gomodifytags = callPackage ../development/tools/gomodifytags { };
 
+  gomplate = callPackage ../development/tools/gomplate { };
+
   go-langserver = callPackage ../development/tools/go-langserver { };
 
   gotests = callPackage ../development/tools/gotests { };
