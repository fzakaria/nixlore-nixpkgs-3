From: "Martin Klepsch" <martinklepsch@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] reference awscli via pkgs.awscli
Date: Tue, 22 Sep 2015 22:01:57 +0000
Message-ID: <10007.patch.9b77dd4d3122@nixpkgs.nixlore.dev>
In-Reply-To: <10007@nixpkgs.nixlore.dev>
References: <10007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10007/commits/9b77dd4d312243174ff695b3a367479356e366e3
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e086f55027f..2f3539136533 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1,4 +1,4 @@
-{ pkgs, stdenv, python, self, awscli }:
+{ pkgs, stdenv, python, self }:
 
 with pkgs.lib;
 
@@ -18198,7 +18198,7 @@ let
       md5 = "e81437360466216a41db6c78d9b46aae";
     };
 
-    propagatedBuildInputs = with self; [ awscli pygments six prompt_toolkit fuzzyfinder configobj click ]
+    propagatedBuildInputs = with self; [ pkgs.awscli pygments six prompt_toolkit fuzzyfinder configobj click ]
         ++ (optionals (pythonOlder "3.4") [ enum34 ])
         ++ (optionals (pythonOlder "2.7") [ ordereddict ]);
 
