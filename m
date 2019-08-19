From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mixpanel: moving pytest and mock to checkInputs
Date: Mon, 19 Aug 2019 15:45:21 +0000
Message-ID: <66941.patch.2478c195db30@nixpkgs.nixlore.dev>
In-Reply-To: <66941@nixpkgs.nixlore.dev>
References: <66941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66941/commits/2478c195db30a451e3ac0165a5abc096971d5e12
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mixpanel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mixpanel/default.nix b/pkgs/development/python-modules/mixpanel/default.nix
index 6a99913c6c8b..e770eedbfc31 100644
--- a/pkgs/development/python-modules/mixpanel/default.nix
+++ b/pkgs/development/python-modules/mixpanel/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     sha256 = "0yq1bcsjzsz7yz4rp69izsdn47rvkld4wki2xmapp8gg2s9i8709";
   };
 
-  buildInputs = [ pytest mock ];
+  checkInputs = [ pytest mock ];
   propagatedBuildInputs = [ six ];
   checkPhase = "py.test tests.py";
 
