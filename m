From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sickbeard: fix build
Date: Sun, 17 Feb 2019 12:38:19 +0000
Message-ID: <55941.patch.d35e3e7c91ce@nixpkgs.nixlore.dev>
In-Reply-To: <55941@nixpkgs.nixlore.dev>
References: <55941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55941/commits/d35e3e7c91cee6bc31dd4e099063e34b98c203bb
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the `pythonEnv` provided by `buildInputs` rather than the one
provided by `buildPythonApplication`.
---
 pkgs/servers/sickbeard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sickbeard/default.nix b/pkgs/servers/sickbeard/default.nix
index 4d6e181c61d2..20840a978c5c 100644
--- a/pkgs/servers/sickbeard/default.nix
+++ b/pkgs/servers/sickbeard/default.nix
@@ -2,8 +2,8 @@
 
 let
   pythonEnv = python2.withPackages(ps: with ps; [ cheetah ]);
-in python2.pkgs.buildPythonApplication rec {
-  name = "sickbeard-${version}";
+in stdenv.mkDerivation rec {
+  pname = "sickbeard";
   version = "2016-03-21";
 
   src = fetchFromGitHub {
