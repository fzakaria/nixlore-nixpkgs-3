From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] http-prompt: init at 0.1.1
Date: Thu, 19 May 2016 21:36:38 +0000
Message-ID: <15563.patch.913df98d9292@nixpkgs.nixlore.dev>
In-Reply-To: <15563@nixpkgs.nixlore.dev>
References: <15563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15563/commits/913df98d9292641e684a9e7fac069f1b79e4e6d8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/http-prompt/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/networking/http-prompt/default.nix

diff --git a/pkgs/tools/networking/http-prompt/default.nix b/pkgs/tools/networking/http-prompt/default.nix
new file mode 100644
index 000000000000..cd18e80f347f
--- /dev/null
+++ b/pkgs/tools/networking/http-prompt/default.nix
@@ -0,0 +1,28 @@
+{ pkgs, stdenv, fetchurl, buildPythonApplication, pythonPackages }:
+
+buildPythonApplication rec {
+  version = "0.1.1";
+  name = "http-prompt";
+
+  src = fetchurl {
+    url = "https://github.com/eliangcs/http-prompt/archive/v${version}.tar.gz";
+    sha256 = "1kzrg357vplfz5hk47inzfpqckf77jzbd2qlqakil8x5n7gz19mm";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    click
+    pkgs.httpie
+    parsimonious
+    prompt_toolkit
+    pygments
+    six
+  ];
+
+  meta = with stdenv.lib; {
+    description = "an interactive command-line HTTP client featuring autocomplete and syntax highlighting";
+    homepage = "https://github.com/eliangcs/http-prompt";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.linux; # can only test on linux
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cdebf913839..eacb15e15182 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1958,6 +1958,8 @@ in
 
   hping = callPackage ../tools/networking/hping { };
 
+  http-prompt = callPackage ../tools/networking/http-prompt { };
+
   httpie = callPackage ../tools/networking/httpie { };
 
   httping = callPackage ../tools/networking/httping {};
