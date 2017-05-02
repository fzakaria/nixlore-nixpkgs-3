From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.pytest-asyncio: enable only for python3
Date: Tue, 02 May 2017 20:36:38 +0000
Message-ID: <25460.patch.8adb26319f48@nixpkgs.nixlore.dev>
In-Reply-To: <25460@nixpkgs.nixlore.dev>
References: <25460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25460/commits/8adb26319f48eec7e8af65ac1b4b726d7bd715e4
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-asyncio/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-asyncio/default.nix b/pkgs/development/python-modules/pytest-asyncio/default.nix
index a8e3f7e02685..966a207e50cf 100644
--- a/pkgs/development/python-modules/pytest-asyncio/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio/default.nix
@@ -1,9 +1,11 @@
-{ stdenv, buildPythonPackage, fetchurl, pytest }:
+{ stdenv, buildPythonPackage, fetchurl, pytest, isPy3k }:
 buildPythonPackage rec {
   name = "${pname}-${version}";
   pname = "pytest-asyncio";
   version = "0.5.0";
 
+  disabled = !isPy3k;
+
   src = fetchurl {
     url = "mirror://pypi/p/${pname}/${name}.tar.gz";
     sha256 = "03sxq8fglr4lw4y6wqlbli9ypr65fxzx6hlpn5wpccx8v5472iff";
