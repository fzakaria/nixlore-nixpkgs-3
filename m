From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] frozendict: disable checks as there are none
Date: Thu, 26 Apr 2018 01:11:57 +0000
Message-ID: <39515.patch.9c194b1b63ff@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515/commits/9c194b1b63ffc92f289a783398f71ce6dfb70d18
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frozendict/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
index 4ec8eff70c6d..94d42206d63d 100644
--- a/pkgs/development/python-modules/frozendict/default.nix
+++ b/pkgs/development/python-modules/frozendict/default.nix
@@ -9,6 +9,9 @@ buildPythonPackage rec {
     sha256 = "0ibf1wipidz57giy53dh7mh68f2hz38x8f4wdq88mvxj5pr7jhbp";
   };
 
+  # frozendict does not come with tests
+  doCheck = false;
+
   meta = with stdenv.lib; {
     homepage = https://github.com/slezica/python-frozendict;
     description = "An immutable dictionary";
