From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tootstream: init at 0.3.7
Date: Sat, 20 Jul 2019 19:40:44 +0000
Message-ID: <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
In-Reply-To: <65187@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187/commits/788e164cbd64add5caba5e5accfa35d94de41132
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/tootstream/default.nix | 29 +++++++++++++++++++
 .../python-modules/mastodonpy/default.nix     |  1 +
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/tootstream/default.nix

diff --git a/pkgs/applications/misc/tootstream/default.nix b/pkgs/applications/misc/tootstream/default.nix
new file mode 100644
index 000000000000..a5ba84170e26
--- /dev/null
+++ b/pkgs/applications/misc/tootstream/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname   = "tootstream";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner  = "magicalraccoon";
+    repo   = "tootstream";
+    rev    = "${version}";
+    sha256 = "00ajry7ac9a8x661bkk1hgp6afaqxc1x34w0wbad40bprdvdzhl3";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    mastodonpy
+    colored
+    humanize
+    emoji
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A commandline interface for interacting with Mastodon instances";
+    homepage    = "https://github.com/magicalraccoon/tootstream";
+    license     = licenses.mit;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/mastodonpy/default.nix b/pkgs/development/python-modules/mastodonpy/default.nix
index d3f25e5b1fa5..b49b2277c380 100644
--- a/pkgs/development/python-modules/mastodonpy/default.nix
+++ b/pkgs/development/python-modules/mastodonpy/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   checkInputs = [ pytest ];
 
   checkPhase = ''
+    rm pytest.ini
     py.test
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e84f95243ed..7617c17a02f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22385,6 +22385,8 @@ in
 
   toot = callPackage ../applications/misc/toot { };
 
+  tootstream = callPackage ../applications/misc/tootstream { };
+
   tootle = callPackage ../applications/misc/tootle { };
 
   toxic = callPackage ../applications/networking/instant-messengers/toxic { };
