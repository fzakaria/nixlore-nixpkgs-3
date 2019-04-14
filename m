From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Simplify dependencies declaration
Date: Sun, 14 Apr 2019 11:35:08 +0000
Message-ID: <59466.patch.4aef43a7771b@nixpkgs.nixlore.dev>
In-Reply-To: <59466@nixpkgs.nixlore.dev>
References: <59466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59466/commits/4aef43a7771b7d0f7bdd2ff4dfce67579f628f76
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanfriendly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/humanfriendly/default.nix b/pkgs/development/python-modules/humanfriendly/default.nix
index 9a6ed2011646..bef32f947c37 100644
--- a/pkgs/development/python-modules/humanfriendly/default.nix
+++ b/pkgs/development/python-modules/humanfriendly/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     sha256 = "33ee8ceb63f1db61cce8b5c800c531e1a61023ac5488ccde2ba574a85be00a85";
   };
 
-  propagatedBuildInputs = [] ++ lib.optional (pythonOlder "3.3") monotonic;
+  propagatedBuildInputs = lib.optional (pythonOlder "3.3") monotonic;
 
   # humanfriendly tests depends on coloredlogs which itself depends on
   # humanfriendly. This lead to infinite recursion when trying to
