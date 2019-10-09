From: "Liam Diprose" <ldi30@uclive.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.ciso8601: init at 2.1.1
Date: Wed, 09 Oct 2019 08:23:13 +0000
Message-ID: <70840.patch.a540820a7091@nixpkgs.nixlore.dev>
In-Reply-To: <70840@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840/commits/a540820a70911c8052cb8eb926103c07d49e7969
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../python-modules/ciso8601/default.nix       | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/ciso8601/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5b7eec82c7a1..f62fc2c06885 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3778,6 +3778,12 @@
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
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30efca26ee5d..462e410322c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1643,6 +1643,10 @@ in {
 
   cmarkgfm = callPackage ../development/python-modules/cmarkgfm { };
 
+  circus = callPackage ../development/python-modules/circus {};
+
+  ciso8601 = callPackage ../development/python-modules/ciso8601 { };
+
   colorcet = callPackage ../development/python-modules/colorcet { };
 
   coloredlogs = callPackage ../development/python-modules/coloredlogs { };
