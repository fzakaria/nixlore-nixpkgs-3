From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.klaus: 0.4.10 -> 0.6.0
Date: Tue, 01 Sep 2015 20:04:06 +0000
Message-ID: <9597.patch.940b84378218@nixpkgs.nixlore.dev>
In-Reply-To: <9597@nixpkgs.nixlore.dev>
References: <9597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9597/commits/940b84378218be911a437d1d2cc9f0d576bcf63c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88973f555004..1e699aafaa6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7295,16 +7295,16 @@ let
   };
 
   klaus = buildPythonPackage rec {
-    version = "0.4.10";
+    version = "0.6.0";
     name = "klaus-${version}";
 
     src = pkgs.fetchurl {
       url = "https://github.com/jonashaag/klaus/archive/${version}.tar.gz";
-      sha256 = "1yq1dz3cd2qdn8vi1ivf6biab76cfmcvis07d6a8039w5wxdzc80";
+      sha256 = "0ab3lxbysnvsx7irlxhiy78clbk4d0gzv2241pqkkvlmqq3968p4";
     };
 
     propagatedBuildInputs = with self;
-      [ humanize httpauth dulwich pygments flask ];
+      [ humanize httpauth dulwich pygments flask six ];
 
     meta = {
       description = "The first Git web viewer that Just Works";
