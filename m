From: "gmarmstrong" <guthrie.armstrong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clustergit: init at 2018-04-18
Date: Tue, 30 Oct 2018 13:06:22 +0000
Message-ID: <49457.patch.d571f6c42499@nixpkgs.nixlore.dev>
In-Reply-To: <49457@nixpkgs.nixlore.dev>
References: <49457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49457/commits/d571f6c4249911c6f80b221fc20b6c52f58f6f50
X-GitHub-Login: gmarmstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 +++++
 pkgs/tools/misc/clustergit/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/clustergit/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a9116f411767..143ef261f780 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1600,6 +1600,11 @@
     github = "globin";
     name = "Robin Gloster";
   };
+  gmarmstrong = {
+    email = "guthrie.armstrong@gmail.com";
+    github = "gmarmstrong";
+    name = "Guthrie McAfee Armstrong";
+  };
   gnidorah = {
     email = "gnidorah@yandex.com";
     github = "gnidorah";
diff --git a/pkgs/tools/misc/clustergit/default.nix b/pkgs/tools/misc/clustergit/default.nix
new file mode 100644
index 000000000000..acdcf6b6a601
--- /dev/null
+++ b/pkgs/tools/misc/clustergit/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "clustergit-${version}";
+  version = "2018-04-18";
+
+  src = fetchFromGitHub {
+    owner = "mnagel";
+    repo = "clustergit";
+    rev = "0d94db95f965c0149eb8423eee991c4d18cf2d59";
+    sha256 = "10v5zq5m1mpzr1xr8y7dkxw654wl9r0hp7n64g4nbjx2ay26yyy4";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R ./clustergit $out/bin/clustergit
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/mnagel/clustergit;
+    description = "Tool for running Git commands on multiple repositories at once";
+    license = licenses.publicDomain;
+    maintainers = [ maintainers.gmarmstrong ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 130a3495c6d2..71bf2a249904 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1154,6 +1154,8 @@ with pkgs;
 
   clipster = callPackage ../tools/misc/clipster { };
 
+  clustergit = callPackage ../tools/misc/clustergit { };
+
   coprthr = callPackage ../development/libraries/coprthr {
     flex = flex_2_5_35;
   };
