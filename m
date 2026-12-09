From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pyliblo3: allow local networking for Darwin tests
Date: Wed, 09 Dec 2026 03:06:31 +0000
Message-ID: <599679.patch.38555039fe6c@nixpkgs.nixlore.dev>
In-Reply-To: <599679@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679/commits/38555039fe6c6b7e7143e17e92c7554694160d37
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyliblo3/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
index f42af94027e3..6cd0796c81ac 100644
--- a/pkgs/development/python-modules/pyliblo3/default.nix
+++ b/pkgs/development/python-modules/pyliblo3/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyliblo3" ];
 
+  # The unit tests bind UDP and TCP sockets.
+  __darwinAllowLocalNetworking = true;
+
   checkPhase = ''
     runHook preCheck
     ${python.interpreter} ./test/unit.py
