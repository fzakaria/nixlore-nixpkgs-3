From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jrnl: disable on Python 2.7
Date: Thu, 14 May 2020 07:47:33 +0000
Message-ID: <87793.patch.75c35b93c156@nixpkgs.nixlore.dev>
In-Reply-To: <87793@nixpkgs.nixlore.dev>
References: <87793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87793/commits/75c35b93c1568c19e135c8f94f0ee924c4c9b530
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/asteval/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asteval/default.nix b/pkgs/development/python-modules/asteval/default.nix
index 66eb6106bf0d..e83618ad02d7 100644
--- a/pkgs/development/python-modules/asteval/default.nix
+++ b/pkgs/development/python-modules/asteval/default.nix
@@ -1,12 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , pytest
 }:
 
 buildPythonPackage rec {
   pname = "asteval";
   version = "0.9.18";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
