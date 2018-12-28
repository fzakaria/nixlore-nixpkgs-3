From: "Robret Soeldner" <r.soeldner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] argtable: init at 2.13
Date: Fri, 28 Dec 2018 12:52:36 +0000
Message-ID: <53007.patch.63a0e0105441@nixpkgs.nixlore.dev>
In-Reply-To: <53007@nixpkgs.nixlore.dev>
References: <53007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53007/commits/63a0e0105441da8f16132a17dd28b5f0cc5883fe
X-GitHub-Login: rsoeldner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  5 +++++
 pkgs/tools/misc/argtable2/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/argtable2/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48474b21235d..142500c3c493 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3781,6 +3781,11 @@
     github = "rprospero";
     name = "Adam Washington";
   };
+  rsoeldner = {
+    email = "r.soeldner@gmail.com";
+    github = "rsoeldner";
+    name = "Robert Soeldner";
+  };
   rszibele = {
     email = "richard@szibele.com";
     github = "rszibele";
diff --git a/pkgs/tools/misc/argtable2/default.nix b/pkgs/tools/misc/argtable2/default.nix
new file mode 100644
index 000000000000..e1eafac625b6
--- /dev/null
+++ b/pkgs/tools/misc/argtable2/default.nix
@@ -0,0 +1,21 @@
+{ stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation rec {
+  name = "argtable-${version}";
+  version = "2.13";
+
+  src = fetchurl {
+    url = mirror://sourceforge/argtable/argtable2-13.tar.gz;
+    sha256 = "1gyxf4bh9jp5gb3l6g5qy90zzcf3vcpk0irgwbv1lc6mrskyhxwg";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://www.argtable.org/;
+    description = "A Cross-Platform, ANSI C Command-Line Parsing Library";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ rsoeldner ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a5192f900df..1b5e7f5587cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -577,6 +577,8 @@ in
 
   argtable = callPackage ../tools/misc/argtable {};
 
+  argtable2 = callPackage ../tools/misc/argtable2 {};
+
   argyllcms = callPackage ../tools/graphics/argyllcms {};
 
   arp-scan = callPackage ../tools/misc/arp-scan { };
