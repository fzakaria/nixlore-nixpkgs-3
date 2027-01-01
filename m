From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.beautifulsoup4: don't test insecure optional dependencies
Date: Fri, 01 Jan 2027 23:55:28 +0000
Message-ID: <610364.patch.42a08983b292@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/42a08983b292213ca88e139c1ff4b344215f8c6e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101235528.2xX8yQNwLD73vOjr9h3PvBam9xXln-F1WZ_6nsIiXDk@z>

---
 pkgs/development/python-modules/beautifulsoup4/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index ea5e40f84a96..14e3094e1b6e 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -68,7 +68,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.filter (p: p.meta.knownVulnerabilities or [ ] == [ ]) (
+    lib.concatAttrValues optional-dependencies
+  );
 
   disabledTests = [
     # fail with latest libxml, by not actually rejecting
