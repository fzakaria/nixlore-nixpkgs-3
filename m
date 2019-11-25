From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vegeta: init at 12.7.0
Date: Mon, 25 Nov 2019 08:57:56 +0000
Message-ID: <74115.patch.942dc2409506@nixpkgs.nixlore.dev>
In-Reply-To: <74115@nixpkgs.nixlore.dev>
References: <74115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74115/commits/942dc240950609afb2efcbdde494fdd29ed8e3a9
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/vegeta/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/networking/vegeta/default.nix

diff --git a/pkgs/tools/networking/vegeta/default.nix b/pkgs/tools/networking/vegeta/default.nix
new file mode 100644
index 000000000000..093da90a7d20
--- /dev/null
+++ b/pkgs/tools/networking/vegeta/default.nix
@@ -0,0 +1,24 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "vegeta";
+  version = "12.7.0";
+
+  goPackagePath = "github.com/tsenart/vegeta";
+  modSha256 = "1wzx9588hjzxq65fxi1zz9xpsw33qq41hpl0j2f077g4m8yxahv5";
+
+  src = fetchFromGitHub {
+    owner = "tsenart";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1wzx9588hjzxq65fxi1zz9xpsw33qq41hpl0j2f077g4m8yxahv5";
+  };
+
+  meta = with lib; {
+    description = "Versatile HTTP load testing tool";
+    homepage = "https://github.com/tsenart/vegeta";
+    license = licenses.mit;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 020e71e63d1a..25d65a585595 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7149,6 +7149,8 @@ in
 
   unrar = callPackage ../tools/archivers/unrar { };
 
+  vegeta = callPackage ../tools/networking/vegeta { };
+
   xar = callPackage ../tools/compression/xar { };
 
   xarchive = callPackage ../tools/archivers/xarchive { };
