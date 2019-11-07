From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.urwid_readline: init at 0.10
Date: Thu, 07 Nov 2019 19:22:57 +0000
Message-ID: <72994.patch.5ee02b32ac08@nixpkgs.nixlore.dev>
In-Reply-To: <72994@nixpkgs.nixlore.dev>
References: <72994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72994/commits/5ee02b32ac0823b9383f92738b430bef28445eae
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/urwid_readline/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/urwid_readline/default.nix

diff --git a/pkgs/development/python-modules/urwid_readline/default.nix b/pkgs/development/python-modules/urwid_readline/default.nix
new file mode 100644
index 000000000000..1208542ac28a
--- /dev/null
+++ b/pkgs/development/python-modules/urwid_readline/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, pythonPackages, pytest }:
+
+buildPythonPackage rec {
+  pname = "urwid_readline";
+  version = "0.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0i7rwxhs686lgzgbwfvl2niw5yhzwjncx8ql7n0sdpk7n6sxq9xq";
+  };
+
+  checkInputs = [ pytest ];
+
+  buildInputs = with pythonPackages; [ urwid ];
+
+  meta = with stdenv.lib; {
+    description = "A textbox edit widget for urwid that supports readline shortcuts";
+    homepage = https://github.com/rr-/urwid_readline;
+    repositories.git = git://github.com/rr-/urwid_readline.git;
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa0a2d6d8ff1..546737b444fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6270,6 +6270,8 @@ in {
 
   urwid = callPackage ../development/python-modules/urwid {};
 
+  urwid_readline = callPackage ../development/python-modules/urwid_readline {};
+
   user-agents = callPackage ../development/python-modules/user-agents { };
 
   variants = callPackage ../development/python-modules/variants { };
