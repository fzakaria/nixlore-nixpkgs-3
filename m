From: "Jon Banafato" <jon@jonafato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: pip: missing setuptools dependency
Date: Fri, 29 Nov 2019 17:15:28 +0000
Message-ID: <74651.patch.3ffecb6b04cd@nixpkgs.nixlore.dev>
In-Reply-To: <74651@nixpkgs.nixlore.dev>
References: <74651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74651/commits/3ffecb6b04cdcb558c3d07fd57dd37fae442042e
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip commands that deal with source distributions require setuptools.
This change unbreaks those commands.
---
 pkgs/development/python-modules/pip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index e1af281b9e91..fe45a2fad4d5 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ bootstrapped-pip ];
+  propagatedBuildInputs = [ setuptools ];
 
   # pip detects that we already have bootstrapped_pip "installed", so we need
   # to force it a little.
