From: "wooosh" <wooosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cetch: init at 071796f
Date: Wed, 16 Oct 2019 21:16:17 +0000
Message-ID: <71265.patch.016a0d88a98f@nixpkgs.nixlore.dev>
In-Reply-To: <71265@nixpkgs.nixlore.dev>
References: <71265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71265/commits/016a0d88a98f2968b0ef37d47f1cd85d8ba8aeff
X-GitHub-Login: wooosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  5 +++++
 pkgs/tools/misc/cetch/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/cetch/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a5b7ce5eaa47..0e62c48fc369 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6890,6 +6890,11 @@
     githubId = 1595132;
     name = "Kranium Gikos Mendoza";
   };
+  wooosh = {
+    email = "crimsonwombat42@gmail.com";
+    github = "wooosh";
+    name = "wooosh";
+  };
   worldofpeace = {
     email = "worldofpeace@protonmail.ch";
     github = "worldofpeace";
diff --git a/pkgs/tools/misc/cetch/default.nix b/pkgs/tools/misc/cetch/default.nix
new file mode 100644
index 000000000000..95305f7735cd
--- /dev/null
+++ b/pkgs/tools/misc/cetch/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, writeText, conf ? null }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "cetch";
+  version = "071796fab4850034f1f45e687021d7ff05d8302a";
+
+  src = fetchFromGitHub {
+    owner = "wooosh";
+    repo = name;
+    rev = version;
+    sha256 = "1mzlprkyd6imn5lm7srw78zxd1wy9xdb7a2diwpdfx1gfif0iimi";
+  };
+
+  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
+  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "A fast, highly customizable system info script written in C";
+    homepage = https://github.com/trvv/cetch;
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.wooosh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca37025f7f31..6e22869aba90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -761,6 +761,8 @@ in
 
   certigo = callPackage ../tools/admin/certigo { };
 
+  cetch = callPackage ../tools/misc/cetch { };
+
   chezmoi = callPackage ../tools/misc/chezmoi { };
 
   chipsec = callPackage ../tools/security/chipsec {
