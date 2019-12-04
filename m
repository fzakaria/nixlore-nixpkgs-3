From: "David" <petrodavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gertty: init at 1.6.0
Date: Wed, 04 Dec 2019 20:35:48 +0000
Message-ID: <74998.patch.1b33b17d7427@nixpkgs.nixlore.dev>
In-Reply-To: <74998@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998/commits/1b33b17d742797423c97f25c400ab6f7553fbf83
X-GitHub-Login: petrodavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/gertty/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/gertty/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5fc08c92e990..44e89c7bbb64 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1667,6 +1667,12 @@
     email = "christoph.senjak@googlemail.com";
     name = "Christoph-Simon Senjak";
   };
+  dav1d23 = {
+    email = "petrodavi@gmail.com";
+    github = "dav1d23";
+    githubId = 10028479;
+    name = "David Petroni";
+  };
   david50407 = {
     email = "me@davy.tw";
     github = "david50407";
diff --git a/pkgs/development/python-modules/gertty/default.nix b/pkgs/development/python-modules/gertty/default.nix
new file mode 100644
index 000000000000..61a0e177d0e1
--- /dev/null
+++ b/pkgs/development/python-modules/gertty/default.nix
@@ -0,0 +1,40 @@
+# Python3 should be used, because
+# "GitPython-3.1.0 not supported for interpreter python2.7"
+{ python3, lib }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gertty";
+  version = "1.6.0";
+
+  buildInputs = with python3.pkgs; [
+    pbr
+    voluptuous
+    dateutil
+    requests
+    urwid
+    ply
+    ordereddict
+    alembic
+    GitPython
+    pyyaml
+  ];
+
+  propagatedBuildInputs = buildInputs;
+  
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "1pvpca59z5rcir7lz2yimwiqjvd8yhnwjskxna2bslyfwv996d8w";
+  };
+
+  # It uses tox, and tox tries to create a virtualenv and download
+  # flake8. Moreover, it looks like there are not really tests.
+  doCheck = false;
+
+  meta = {
+    homepage = "http://ttygroup.org/gertty/index.html";
+    description = "Gertty is a console-based interface to the Gerrit Code Review system.";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ dav1d23 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0773a1984ab5..661dc74503f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -721,6 +721,8 @@ in {
 
   getmac = callPackage ../development/python-modules/getmac { };
 
+  gertty = callPackage ../development/python-modules/gertty { };
+
   gidgethub = callPackage ../development/python-modules/gidgethub { };
 
   gin-config = callPackage ../development/python-modules/gin-config { };
