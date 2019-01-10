From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fff: init at 0.3.2
Date: Thu, 10 Jan 2019 03:46:28 +0000
Message-ID: <53730.patch.07680e4e4ab6@nixpkgs.nixlore.dev>
In-Reply-To: <53730@nixpkgs.nixlore.dev>
References: <53730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53730/commits/07680e4e4ab6c4465cb9e1b3b3ec5aec12a37ae1
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 ++++
 pkgs/applications/misc/fff/default.nix | 34 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/misc/fff/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2d892408712d..fcb8ca25fdc9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4286,6 +4286,11 @@
     github = "t184256";
     name = "Alexander Sosedkin";
   };
+  tadeokondrak = {
+    email = "me@tadeo.ca";
+    github = "tadeokondrak";
+    name = "Tadeo Kondrak";
+  };
   tadfisher = {
     email = "tadfisher@gmail.com";
     github = "tadfisher";
diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
new file mode 100644
index 000000000000..f3bc5099d56e
--- /dev/null
+++ b/pkgs/applications/misc/fff/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchFromGitHub, makeWrapper,
+  bash, xdg_utils, file, coreutils }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "fff";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "dylanaraps";
+    repo = name;
+    rev = version;
+    sha256 = "00yaxmhdyrf1pr82kiqgw2gszmwsw45pysm9vg77yppiq40flabv";
+  };
+
+  pathAdd = makeSearchPath "bin" [ xdg_utils file coreutils ];
+  buildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/man/man1,share/doc/fff}
+    mv ${name} $out/bin
+    wrapProgram $out/bin/${name} --prefix PATH : ${pathAdd}
+    mv ${name}.1 $out/share/man/man1
+    mv README.md $out/share/doc/fff
+  '';
+
+  meta = with stdenv.lib; {
+      description = "Fucking Fast File-Manager";
+      homepage = https://github.com/dylanaraps/fff;
+      license = licenses.mit;
+      maintainers = [ maintainers.tadeokondrak ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20d682fcedba..b4e8da1829e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9680,6 +9680,8 @@ in
 
   ffcast = callPackage ../tools/X11/ffcast { };
 
+  fff = callPackage ../applications/misc/fff { };
+
   fflas-ffpack = callPackage ../development/libraries/fflas-ffpack {
     # We need to use blas instead of openblas on darwin,
     # see https://github.com/NixOS/nixpkgs/pull/45013.
