From: "Clemens Manert" <Clemens@Manert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termdown: init at 1.11.0
Date: Thu, 02 Mar 2017 19:24:18 +0000
Message-ID: <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
In-Reply-To: <23403@nixpkgs.nixlore.dev>
References: <23403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23403/commits/7a46f15bc9febb5fbb778c53cbca3ae8429bf6ec
X-GitHub-Login: clemensmanert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/termdown/default.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 pkgs/top-level/python-packages.nix          |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/termdown/default.nix

diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
new file mode 100644
index 000000000000..2909212d549b
--- /dev/null
+++ b/pkgs/applications/misc/termdown/default.nix
@@ -0,0 +1,27 @@
+{ pkgs, stdenv, fetchFromGitHub, buildPythonApplication,
+click, pyfiglet, dateutil}:
+
+with stdenv.lib;
+
+buildPythonApplication rec {
+
+  name    = "termdown-${version}";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+      rev    = "d1e3504e02ad49013595112cb03fbf175822e58d";
+      sha256 = "1i6fxymg52q95n0cbm4imdxh6yvpj3q57yf7w9z5d9pr35cf1iq5";
+      repo   = "termdown";
+      owner  = "trehn";
+  };
+
+  propagatedBuildInputs = [ dateutil click pyfiglet ];
+
+  meta = with stdenv.lib; {
+     description     = "Starts a countdown to or from TIMESPEC";
+     longDescription = "Countdown timer and stopwatch in your terminal";
+     homepage        = https://github.com/trehn/termdown;
+     license         = licenses.gpl3;
+     platforms       = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b477a9df8320..2cf39e2d8975 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15456,6 +15456,8 @@ with pkgs;
 
   telepathy_idle = callPackage ../applications/networking/instant-messengers/telepathy/idle {};
 
+  inherit (pythonPackages) termdown;
+
   terminal-notifier = callPackage ../applications/misc/terminal-notifier {};
 
   terminator = callPackage ../applications/misc/terminator {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7a7e38d5b26..fd8e237ced19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25935,6 +25935,8 @@ in {
     };
   };
 
+  termdown = callPackage ../applications/misc/termdown {};
+
   traits = buildPythonPackage rec {
     name = "traits-${version}";
     version = "4.5.0";
