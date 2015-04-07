From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-packages: disable the tests for Mako with PyPy
Date: Tue, 07 Apr 2015 14:53:21 +0000
Message-ID: <7241.patch.5f562c14aa31@nixpkgs.nixlore.dev>
In-Reply-To: <7241@nixpkgs.nixlore.dev>
References: <7241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7241/commits/5f562c14aa31916ec77dcdafda7a32ba3bcd7158
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See issue https://bitbucket.org/zzzeek/mako/issue/238 for details.
---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b845dcd3875..2b992cfe4ec6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6263,6 +6263,10 @@ let
       md5 = "9f0aafd177b039ef67b90ea350497a54";
     };
 
+    # Check is disabled due to this issue:
+    # https://bitbucket.org/zzzeek/mako/issue/238
+    doCheck = !isPyPy;
+
     buildInputs = with self; [ markupsafe nose mock ];
     propagatedBuildInputs = with self; [ markupsafe ];
 
