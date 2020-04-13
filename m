From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: init at 3.6.0
Date: Mon, 13 Apr 2020 14:21:28 +0000
Message-ID: <85157.patch.7036817a8f57@nixpkgs.nixlore.dev>
In-Reply-To: <85157@nixpkgs.nixlore.dev>
References: <85157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85157/commits/7036817a8f57e9c6253e6d218ae823c22e93cec9
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gomplate/default.nix | 36 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/gomplate/default.nix

diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
new file mode 100644
index 000000000000..8ad7ec7646b5
--- /dev/null
+++ b/pkgs/development/tools/gomplate/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "gomplate";
+  version = "3.6.0";
+
+  # Git revision as defined here:
+  # https://github.com/hairyhenderson/gomplate/blob/eb2dbf65167e8bef7b62615c30431d75adc4e4b6/Makefile#L13
+  rev = "564f5588";
+
+  src = fetchFromGitHub {
+    owner = "hairyhenderson";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0b936fa92v4p50xmbi53y11a7s02bhzn6n7svy5vbbpryrfnjmf9";
+  };
+
+  preBuild = ''
+    export buildFlagsArray+=(
+      "-ldflags=
+        -w -s
+        -X ${goPackagePath}/v3/version.Version=${version}
+        -X ${goPackagePath}/v3/version.GitCommit=${rev}")
+  '';
+
+  goPackagePath = "github.com/hairyhenderson/gomplate";
+  modSha256 = "1jg9xzbpi8b4jpg234gqnfsbf43jlngsrj3f1iz80niv8gnlidfy";
+
+  meta = with stdenv.lib; {
+    description = "A flexible commandline tool for template rendering. Supports lots of local and remote datasources";
+    homepage = "https://gomplate.ca/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jlesquembre ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a460c520cf9d..0c43efad7ac8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16750,6 +16750,8 @@ in
 
   gomodifytags = callPackage ../development/tools/gomodifytags { };
 
+  gomplate = callPackage ../development/tools/gomplate { };
+
   go-langserver = callPackage ../development/tools/go-langserver { };
 
   gotests = callPackage ../development/tools/gotests { };
