From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-slim: init at 1.26.1
Date: Thu, 12 Dec 2019 14:28:07 +0000
Message-ID: <75564.patch.e2ea94f9200e@nixpkgs.nixlore.dev>
In-Reply-To: <75564@nixpkgs.nixlore.dev>
References: <75564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75564/commits/e2ea94f9200ef9686d52e83e4427534a92dd4255
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/docker-slim/default.nix | 29 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/docker-slim/default.nix

diff --git a/pkgs/tools/misc/docker-slim/default.nix b/pkgs/tools/misc/docker-slim/default.nix
new file mode 100644
index 000000000000..c5aef1038bab
--- /dev/null
+++ b/pkgs/tools/misc/docker-slim/default.nix
@@ -0,0 +1,29 @@
+{ buildGoModule, fetchFromGitHub, stdenv, docker }:
+
+buildGoModule rec {
+  pname = "docker-slim";
+  version = "1.26.1";
+
+  goPackagePath = "github.com/docker-slim/docker-slim";
+  src = fetchFromGitHub {
+    owner = "docker-slim";
+    repo = pname;
+    rev = version;
+    sha256 = "01bjb14z7yblm7qdqrx1j2pw5x5da7a6np4rkzay931gly739gbh";
+  };
+
+  subPackages = [ "cmd/docker-slim" "cmd/docker-slim-sensor" ];
+
+  modSha256 = "05sayqbr65x98bx61ma6xnkvcsbr9g1lsviazc4szzqdizfck8yr";
+
+  meta = with stdenv.lib; {
+    description = "Minify and secure Docker containers";
+    homepage = "https://github.com/docker-slim/docker-slim";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = docker.meta.platforms;
+    # internal/app/sensor/monitors/ptrace/monitor.go:151:16: undefined: system.CallNumber
+    # internal/app/sensor/monitors/ptrace/monitor.go:161:15: undefined: system.CallReturnValue
+    badPlatforms = [ "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1e5c1760f78..ce5a713e1b7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -201,6 +201,8 @@ in
 
   docker-ls = callPackage ../tools/misc/docker-ls { };
 
+  docker-slim = callPackage ../tools/misc/docker-slim { };
+
   docker-sync = callPackage ../tools/misc/docker-sync { };
 
   docui = callPackage ../tools/misc/docui { };
