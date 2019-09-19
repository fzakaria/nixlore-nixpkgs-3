From: "Georges Dubus" <georges.dubus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpie: add missing 'setuptools' to propagatedBuildInputs
Date: Thu, 19 Sep 2019 11:50:01 +0000
Message-ID: <69094.patch.55bf3b482cf6@nixpkgs.nixlore.dev>
In-Reply-To: <69094@nixpkgs.nixlore.dev>
References: <69094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69094/commits/55bf3b482cf6ca9b7c417217d5255873a65a9b6b
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side-effect of f7e28bf, the build no longer propagated 'setuptools', which
is a run-time dependency. See #68314 for further details.
---
 pkgs/tools/networking/httpie/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/httpie/default.nix b/pkgs/tools/networking/httpie/default.nix
index 6395fcf09eb5..09a9ade75ce0 100644
--- a/pkgs/tools/networking/httpie/default.nix
+++ b/pkgs/tools/networking/httpie/default.nix
@@ -9,7 +9,7 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "103fcigpxf4nqmrdqjnyz7d9n4n16906slwmmqqc0gkxv8hnw6vd";
   };
 
-  propagatedBuildInputs = with pythonPackages; [ pygments requests ];
+  propagatedBuildInputs = with pythonPackages; [ pygments requests setuptools ];
 
   doCheck = false;
 
