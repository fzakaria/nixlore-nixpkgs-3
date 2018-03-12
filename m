From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] tests: add youtube-dl test
Date: Mon, 12 Mar 2018 02:06:15 +0000
Message-ID: <36842.patch.d8f283d5c528@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/d8f283d5c52872e5d67d1773112198688ebd478a
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/composer.nix             |  2 ++
 tests/default.nix              |  1 +
 tests/youtube-dl/default.nix   | 21 +++++++++++++++++++++
 tests/youtube-dl/index.html    | 11 +++++++++++
 tests/youtube-dl/lighttpd.conf |  2 ++
 tests/youtube-dl/pretend.mp4   |  1 +
 6 files changed, 38 insertions(+)
 create mode 100644 tests/youtube-dl/default.nix
 create mode 100644 tests/youtube-dl/index.html
 create mode 100644 tests/youtube-dl/lighttpd.conf
 create mode 100644 tests/youtube-dl/pretend.mp4

diff --git a/tests/composer.nix b/tests/composer.nix
index dc4b4ea58eec..a6aacd282cd2 100644
--- a/tests/composer.nix
+++ b/tests/composer.nix
@@ -26,4 +26,6 @@ rec {
   evince = callPackage ./evince.nix {
     pdfTest = imagemagick-pdf;
   };
+
+  youtube-dl = callPackage ./youtube-dl/default.nix {};
 }
diff --git a/tests/default.nix b/tests/default.nix
index 37cf2f55e6fc..264599de8fde 100644
--- a/tests/default.nix
+++ b/tests/default.nix
@@ -9,5 +9,6 @@ with import ./composer.nix { inherit pkgs; };
     imagemagick-pdf
     zathura
     evince
+    youtube-dl
     ;
 }
diff --git a/tests/youtube-dl/default.nix b/tests/youtube-dl/default.nix
new file mode 100644
index 000000000000..a9cfea7355a8
--- /dev/null
+++ b/tests/youtube-dl/default.nix
@@ -0,0 +1,21 @@
+{ runCommand, substituteAll, lighttpd, youtube-dl, curl, port ? 9987 }:
+let _port = builtins.toString port; in
+runCommand "test-youtube-dl" {
+  buildInputs = [
+          lighttpd youtube-dl curl
+          ];
+  port=_port;
+  documentRoot = ./.;
+} ''
+  substituteAll ${./lighttpd.conf} lighttpd.conf
+  lighttpd -f lighttpd.conf &
+  while ! curl -I http://127.0.0.1:$port ; do
+    echo waiting for lighttpd
+    sleep 1
+  done
+  curl -v http://127.0.0.1:$port/index.html
+  youtube-dl -vvvvvv http://127.0.0.1:$port/index.html -o result.mp4
+  diff -sqr ${./pretend.mp4} result.mp4 | grep identical
+
+  touch "$out"
+''
diff --git a/tests/youtube-dl/index.html b/tests/youtube-dl/index.html
new file mode 100644
index 000000000000..ca693cc566e9
--- /dev/null
+++ b/tests/youtube-dl/index.html
@@ -0,0 +1,11 @@
+<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
+<html>
+<head>
+	<title> </title>
+	<meta content="text/html; charset=utf-8" http-equiv="Content-Type" />
+</head>
+<body>
+        <video src="./pretend.mp4"></video>
+</body>
+</html>
+
diff --git a/tests/youtube-dl/lighttpd.conf b/tests/youtube-dl/lighttpd.conf
new file mode 100644
index 000000000000..9686da5a8331
--- /dev/null
+++ b/tests/youtube-dl/lighttpd.conf
@@ -0,0 +1,2 @@
+server.port = @port@
+server.document-root = "@documentRoot@"
diff --git a/tests/youtube-dl/pretend.mp4 b/tests/youtube-dl/pretend.mp4
new file mode 100644
index 000000000000..0e63a3c8963c
--- /dev/null
+++ b/tests/youtube-dl/pretend.mp4
@@ -0,0 +1 @@
+f55wmfqhv03e
