From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27: add patch for CVE-2018-14647
Date: Fri, 28 Dec 2018 01:46:28 +0000
Message-ID: <52996.patch.ed99794fc102@nixpkgs.nixlore.dev>
In-Reply-To: <52996@nixpkgs.nixlore.dev>
References: <52996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52996/commits/ed99794fc10266a044cdea761010c6b28db7da34
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/2.7/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index ff1497a24e46..d531af7dd4c6 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -80,6 +80,11 @@ let
         url = "https://github.com/python/cpython/pull/8985.patch";
         sha256 = "1c8nq2c9sjqa8ipl62hiandg6a7lzrwwfhi3ky6jd3pxgyalrh97";
       })
+      # CVE-2018-14647. See https://bugs.python.org/issue34623
+      (fetchpatch {
+        url = "https://github.com/python/cpython/commit/18b20bad75b4ff0486940fba4ec680e96e70f3a2.patch";
+        sha256 = "0qm1x603l922xa3g9qdf2zd0wyxkszgab7pgk29cx5af3y3fwaxx";
+      })
     ] ++ optionals (x11Support && stdenv.isDarwin) [
       ./use-correct-tcl-tk-on-darwin.patch
     ] ++ optionals stdenv.isLinux [
