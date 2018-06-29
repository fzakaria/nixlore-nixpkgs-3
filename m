From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.salmon-mail: fix tests
Date: Fri, 29 Jun 2018 05:52:41 +0000
Message-ID: <42753.patch.b1abfb01328c@nixpkgs.nixlore.dev>
In-Reply-To: <42753@nixpkgs.nixlore.dev>
References: <42753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42753/commits/b1abfb01328c7f9e13bceb1e00d37e5aab143d60
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/salmon-mail/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
index 19ddbca4d03a..7b06c2277cd5 100644
--- a/pkgs/development/python-modules/salmon-mail/default.nix
+++ b/pkgs/development/python-modules/salmon-mail/default.nix
@@ -14,6 +14,12 @@ buildPythonPackage rec {
   checkInputs = [ nose jinja2 mock ];
   propagatedBuildInputs = [ chardet dnspython lmtpd pythondaemon six ];
 
+  # The tests use salmon executable installed by salmon itself so we need to add
+  # that to PATH
+  checkPhase = ''
+    PATH=$out/bin:$PATH nosetests .
+  '';
+
   meta = with stdenv.lib; {
     homepage = http://salmon-mail.readthedocs.org/;
     description = "Pythonic mail application server";
