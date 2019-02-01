From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] social-auth-app-django: init at 3.1.0
Date: Fri, 01 Feb 2019 03:15:20 +0000
Message-ID: <55027.patch.09e1fd99891c@nixpkgs.nixlore.dev>
In-Reply-To: <55027@nixpkgs.nixlore.dev>
References: <55027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55027/commits/09e1fd99891c4c7fdca445fd7cee0648f5042003
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../social-auth-app-django/default.nix        | 30 +++++++++++++++++++
 .../social-auth-core/default.nix              | 29 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 3 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/social-auth-app-django/default.nix
 create mode 100644 pkgs/development/python-modules/social-auth-core/default.nix

diff --git a/pkgs/development/python-modules/social-auth-app-django/default.nix b/pkgs/development/python-modules/social-auth-app-django/default.nix
new file mode 100644
index 000000000000..e854e5ee6099
--- /dev/null
+++ b/pkgs/development/python-modules/social-auth-app-django/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, buildPythonPackage, isPyPy, fetchFromGitHub
+, six, social-auth-core }:
+
+buildPythonPackage rec {
+  pname = "social-auth-app-django";
+  version = "3.1.0";
+
+  disabled = isPyPy;
+
+  src = fetchFromGitHub {
+    owner = "python-social-auth";
+    repo = "social-app-django";
+    rev = version;
+    sha256 = "1h0hc83pfjm1wn6ylypkfcrwn4rf530nsyjnwgv4h5n80n8vkyha";
+  };
+
+  # checkInputs = [ mock django ];
+
+  propagatedBuildInputs = [ six social-auth-core ];
+
+  # manage.py failed to setup DJANGO_SETTINGS_MODULE (i guess path issue?)
+  doCheck = false;
+
+  meta = with lib; {
+    description = "social authentication/registration mechanism with support for several frameworks and auth providers";
+    homepage = https://github.com/python-social-auth/social-app-django;
+    maintainers= with maintainers; [ peterromfeldhk ];
+    # license = with licenses; [ ??? ]; no idea what license this is
+  };
+}
diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
new file mode 100644
index 000000000000..ba6d5360aadd
--- /dev/null
+++ b/pkgs/development/python-modules/social-auth-core/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, buildPythonPackage, isPyPy, fetchFromGitHub
+, six, requests_oauthlib, python3-openid }:
+
+buildPythonPackage rec {
+  pname = "social-auth-core";
+  version = "3.0.0";
+
+
+  src = fetchFromGitHub {
+    owner = "python-social-auth";
+    repo = "social-core";
+    rev = version;
+    sha256 = "0kf6swarf0pipx6mxxww7iqfj02agpm8c3c0qm59h71xawl93syk";
+  };
+
+  # checkInputs = [ xmlsec pkgconfig libxml2 ];
+
+  propagatedBuildInputs = [ six requests_oauthlib python3-openid ];
+
+  # im stuck with `Could not find xmlsec1 config. Are libxmlsec1-dev and pkg-config installed?`
+  doCheck = false;
+
+  meta = with lib; {
+    description = "social authentication/registration mechanism with support for several frameworks and auth providers";
+    homepage = https://github.com/python-social-auth/social-core;
+    maintainers= with maintainers; [ peterromfeldhk ];
+    # license = with licenses; [ ??? ]; no idea what license this is
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4db7eb9fbf71..43d86a98314e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4023,6 +4023,10 @@ in {
 
   snuggs = callPackage ../development/python-modules/snuggs { };
 
+  social-auth-app-django = callPackage ../development/python-modules/social-auth-app-django { };
+
+  social-auth-core = callPackage ../development/python-modules/social-auth-core { };
+
   spake2 = callPackage ../development/python-modules/spake2 { };
 
   sphfile = callPackage ../development/python-modules/sphfile { };
