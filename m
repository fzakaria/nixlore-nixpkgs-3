From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] attic: new package
Date: Mon, 02 Mar 2015 08:17:12 +0000
Message-ID: <6626.patch.739bf38b49e3@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/739bf38b49e3bb01d751fe10b7fd99b5dd6dac3f
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attic is a deduplication backup program.

This commit is a cherry-pick + squash of the following commits from the
master branch:

1a79e7ffdc8733e8598b60df10846ded8a0992b7 attic: fetchurl -> fetchzip
bee4a4e5dc47bc7df6b67f1259c585088e566a55 attic: fix sha256
ec5e916f6fd440c6824f3d8d488a7e4a1fe5f205 attic: add maintainer and platforms
1fde0738ca9b4ca6148f97dd4233b0ecd0ac551a attic: fix missing modules at runtime
4a0aff5f3b9f12d4f21636ce975a98180e41aaef attic: upgrade to 0.14
a8af7f16ce997ebee115d44c16847ab1ea0688a1 attic: expression cleanup
110333abd3e5ebd4784bfcdb1f4dbd5725a3bff5 attic: fix path to OPENSSL headers.
6dc9ea2a2c8f4df6fa1b32de8095bf086acd36fd Package attic-backup.org
---
 lib/maintainers.nix                 |  1 +
 pkgs/tools/backup/attic/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/backup/attic/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index c7d1ec5ece88..3eb9581c623e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -177,6 +177,7 @@
   wjlroe = "William Roe <willroe@gmail.com>";
   wkennington = "William A. Kennington III <william@wkennington.com>";
   wmertens = "Wout Mertens <Wout.Mertens@gmail.com>";
+  wscott = "Wayne Scott <wsc9tt@gmail.com>";
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
   yarr = "Dmitry V. <savraz@gmail.com>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
diff --git a/pkgs/tools/backup/attic/default.nix b/pkgs/tools/backup/attic/default.nix
new file mode 100644
index 000000000000..99190021e23c
--- /dev/null
+++ b/pkgs/tools/backup/attic/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchzip, python3Packages, openssl, acl }:
+
+python3Packages.buildPythonPackage rec {
+  name = "attic-0.14";
+  namePrefix = "";
+
+  src = fetchzip {
+    url = "https://github.com/jborg/attic/archive/0.14.tar.gz";
+    sha256 = "17y7kihykaf84sy9cm00fn4wcc7rnhv2792kcwplylz7dsm7ksiw";
+  };
+
+  propagatedBuildInputs = with python3Packages;
+    [ cython msgpack openssl acl ];
+
+  preConfigure = ''
+    export ATTIC_OPENSSL_PREFIX="${openssl}"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A deduplication backup program";
+    homepage = "https://attic-backup.org";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.wscott ];
+    platforms = platforms.unix; # Darwin and FreeBSD mentioned on homepage
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b60491cedd2a..b0f649301385 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -514,6 +514,8 @@ let
     };
   };
 
+  attic = callPackage ../tools/backup/attic { };
+
   awscli = callPackage ../tools/admin/awscli { };
 
   ec2_api_tools = callPackage ../tools/virtualization/ec2-api-tools { };
