From: "Frederic LeBel" <frederic.lebel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added mdp-0.93
Date: Thu, 05 Feb 2015 20:53:37 +0000
Message-ID: <6185.patch.1e509d011d94@nixpkgs.nixlore.dev>
In-Reply-To: <6185@nixpkgs.nixlore.dev>
References: <6185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6185/commits/1e509d011d9441eeb83cc5ebf55b5afe0606b5d8
X-GitHub-Login: fredlebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A command-line based markdown presentation tool.
---
 pkgs/applications/misc/mdp/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/misc/mdp/default.nix

diff --git a/pkgs/applications/misc/mdp/default.nix b/pkgs/applications/misc/mdp/default.nix
new file mode 100644
index 000000000000..2e94414235db
--- /dev/null
+++ b/pkgs/applications/misc/mdp/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchFromGitHub, ncurses }:
+
+stdenv.mkDerivation {
+  name = "mdp-0.93";
+
+  src = fetchFromGitHub {
+    owner = "visit1985";
+    repo = "mdp";
+    rev = "09d6bd1a8a33fac75a999f0822ec10cb77fbc072";
+    sha256 = "0ksa0zqzv1yb8nspxp2vww7bp9y99pcma1vx3cixd3qb5y5ljn1n";
+  };
+
+  makeFlags = "PREFIX=$(out)";
+
+  buildInputs = [ ncurses ];
+
+  meta = {
+    homepage = https://github.com/visit1985/mdp;
+    description = "A command-line based markdown presentation tool";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fe6b9f53fe5..5630f15b5704 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1756,6 +1756,8 @@ let
     inherit (gnome) scrollkeeper;
   };
 
+  mdp = callPackage ../applications/misc/mdp { };
+
   mednafen = callPackage ../misc/emulators/mednafen { };
 
   mednafen-server = callPackage ../misc/emulators/mednafen/server.nix { };
