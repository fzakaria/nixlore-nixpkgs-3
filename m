From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.webob: reinstate tests, move test dependencies to checkInputs
Date: Fri, 03 May 2019 19:10:25 +0000
Message-ID: <60888.patch.ea06a01ba332@nixpkgs.nixlore.dev>
In-Reply-To: <60888@nixpkgs.nixlore.dev>
References: <60888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60888/commits/ea06a01ba332eee24ec15978dae4a2cb5467b2c9
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webob/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/webob/default.nix b/pkgs/development/python-modules/webob/default.nix
index bd2e0574a476..af7215741ba4 100644
--- a/pkgs/development/python-modules/webob/default.nix
+++ b/pkgs/development/python-modules/webob/default.nix
@@ -14,7 +14,10 @@ buildPythonPackage rec {
     sha256 = "05aaab7975e0ee8af2026325d656e5ce14a71f1883c52276181821d6d5bf7086";
   };
 
-  propagatedBuildInputs = [ nose pytest ];
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    pytest tests/
+  '';
 
   meta = with stdenv.lib; {
     description = "WSGI request and response object";
