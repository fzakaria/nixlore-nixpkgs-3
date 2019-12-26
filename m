From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glow: init at 0.1.3
Date: Thu, 26 Dec 2019 09:06:40 +0000
Message-ID: <76530.patch.1c87547026d0@nixpkgs.nixlore.dev>
In-Reply-To: <76530@nixpkgs.nixlore.dev>
References: <76530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76530/commits/1c87547026d0b33f2beeb07bed36074706eedcfa
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/glow/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/text/glow/default.nix

diff --git a/pkgs/tools/text/glow/default.nix b/pkgs/tools/text/glow/default.nix
new file mode 100644
index 000000000000..5f18605579f7
--- /dev/null
+++ b/pkgs/tools/text/glow/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "glow";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "charmbracelet";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "16zadrp42y01hi83hg47cw6c9zpw8z4xfssb5pxkmd2ynihaxfv5";
+  };
+
+  modSha256 = "1q67j9wg0kgb41zjgdbcrywxbwh597n8shwnwgl2xa6f7fvzpr4f";
+
+  meta = with lib; {
+    description = "Render markdown on the CLI, with pizzazz!";
+    homepage = "https://github.com/charmbracelet/glow";
+    license = licenses.mit;
+    maintainers = with maintainers; [ filalex77 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4478215e38c3..96f0abb1b6f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3552,6 +3552,8 @@ in
 
   glogg = libsForQt5.callPackage ../tools/text/glogg { };
 
+  glow = callPackage ../tools/text/glow { };
+
   glxinfo = callPackage ../tools/graphics/glxinfo { };
 
   gmrender-resurrect = callPackage ../tools/networking/gmrender-resurrect {
