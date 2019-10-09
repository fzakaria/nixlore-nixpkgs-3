From: "Liam Diprose" <ldi30@uclive.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.ciso8601: init at 2.1.1
Date: Wed, 09 Oct 2019 08:08:10 +0000
Message-ID: <70837.patch.c11de1d4cc58@nixpkgs.nixlore.dev>
In-Reply-To: <70837@nixpkgs.nixlore.dev>
References: <70837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70837/commits/c11de1d4cc58838666ca3db29a98fe7152422c78
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../python-modules/ciso8601/default.nix       | 32 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/ciso8601/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7be726592f08..39f51bf27499 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3661,6 +3661,12 @@
     githubId = 307589;
     name = "Nathaniel Baxter";
   };
+  liamdiprose = {
+    email = "liam@liamdiprose.com";
+    github = "liamdiprose";
+    githubId = 1769386;
+    name = "Liam Diprose";
+  };
   liff = {
     email = "liff@iki.fi";
     github = "liff";
diff --git a/pkgs/development/python-modules/ciso8601/default.nix b/pkgs/development/python-modules/ciso8601/default.nix
new file mode 100644
index 000000000000..192f12eb2995
--- /dev/null
+++ b/pkgs/development/python-modules/ciso8601/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, isPy27
+, fetchFromGitHub
+, pytz
+, unittest2
+}:
+
+buildPythonPackage rec {
+  pname = "ciso8601";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "closeio";
+    repo = "ciso8601";
+    rev = "v${version}";
+    sha256 = "143b6mqhjnggvcd0wwbaj6k5g9820whx2q94145cb5bqgwq1lc5m";
+  };
+
+  propagatedBuildInputs = [ pytz ];
+
+  checkInputs = [ pytz ]
+   ++ lib.optional isPy27 unittest2;
+
+  meta = with lib; {
+    description = "Fast ISO8601 date time parser for Python written in C";
+    homepage = https://github.com/closeio/ciso8601;
+    license = licenses.mit;
+    maintainers = with maintainers; [ liamdiprose ];
+  };
+
+}
