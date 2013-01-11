From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/38] modules propgate recursivePthLoader
Date: Fri, 11 Jan 2013 12:44:57 +0000
Message-ID: <258.patch.a59164e9312f@nixpkgs.nixlore.dev>
In-Reply-To: <258@nixpkgs.nixlore.dev>
References: <258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258/commits/a59164e9312f35e4fa45b6168c8b03d315db4b7c
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative would be to include it with the plain `python`.
---
 pkgs/development/python-modules/generic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index 2e5601ae17c4..c7157110758a 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -53,6 +53,8 @@ python.stdenv.mkDerivation (attrs // {
 
   buildInputs = [ python wrapPython setuptools ] ++ buildInputs ++ pythonPath;
 
+  propagatedBuildInputs = propagatedBuildInputs ++ [ recursivePthLoader ];
+
   pythonPath = [ setuptools ] ++ pythonPath;
 
   preConfigure = ''
