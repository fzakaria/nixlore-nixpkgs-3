From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.archinfo: init at 8.19.10.30
Date: Fri, 15 Nov 2019 16:55:27 +0000
Message-ID: <73464.patch.a93a842e6fd6@nixpkgs.nixlore.dev>
In-Reply-To: <73464@nixpkgs.nixlore.dev>
References: <73464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73464/commits/a93a842e6fd61b18689032fbc25d4ce41c42445c
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/archinfo/default.nix       | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/archinfo/default.nix

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
new file mode 100644
index 000000000000..9c85e7dbc861
--- /dev/null
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, nose
+, pkgs
+}:
+
+buildPythonPackage rec {
+  pname = "archinfo";
+  version = "8.19.10.30";
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = pname;
+    rev = "ddcd3a60256789b0ed3302907cb798bf01b1c5e6"; # versions are only tagged on PyPi
+    sha256 = "1wvqhrxynj652jpzcn1nmrbchxxwwfwqrgfwrhhynyxrw1gal84m";
+  };
+
+  checkInputs = [ nose ];
+  checkPhase = ''
+    nosetests tests/
+  '';
+
+  meta = with pkgs.lib; {
+    description = "A collection of classes that contain architecture-specific information";
+    homepage = "https://github.com/angr/archinfo";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.pamplemousse ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f61ca230c075..0bc37393cbba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -181,6 +181,8 @@ in {
 
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
 
+  archinfo = disabledIf (!isPy3k) (callPackage ../development/python-modules/archinfo { });
+
   asana = callPackage ../development/python-modules/asana { };
 
   asdf = callPackage ../development/python-modules/asdf { };
