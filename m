From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] pythonPackages.wtf-peewee: init at 3.0.0
Date: Thu, 23 May 2019 22:12:32 +0000
Message-ID: <61977.patch.16972037c1e8@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/16972037c1e8228b67ac7a377dd98f797d36c839
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wtf-peewee/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/wtf-peewee/default.nix

diff --git a/pkgs/development/python-modules/wtf-peewee/default.nix b/pkgs/development/python-modules/wtf-peewee/default.nix
new file mode 100644
index 000000000000..38b2c9d3e548
--- /dev/null
+++ b/pkgs/development/python-modules/wtf-peewee/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, flask
+, peewee
+, wtforms
+}:
+
+buildPythonPackage rec {
+  pname = "wtf-peewee";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "10qjhyhcfvvfwhsx4ldc58gyrp2zm1pigygw4wrxm5c5dh9mvl5c";
+  };
+
+  buildInputs = [ peewee wtforms ];
+
+  propagatedBuildInputs = [
+    peewee
+    wtforms
+  ];
+
+  meta = with stdenv.lib; {
+    description = "WTForms integration for peewee";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero ];
+    homepage = https://github.com/coleifer/wtf-peewee;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc68113505c9..23ea869b3c44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2717,6 +2717,8 @@ in {
 
   flask_wtf = callPackage ../development/python-modules/flask-wtf { };
 
+  wtf-peewee = callPackage ../development/python-modules/wtf-peewee { };
+
   wtforms = callPackage ../development/python-modules/wtforms { };
 
   graph-tool = callPackage ../development/python-modules/graph-tool/2.x.x.nix {
