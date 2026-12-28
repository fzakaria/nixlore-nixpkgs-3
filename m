From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fhirpy: relax flit-core
Date: Mon, 28 Dec 2026 15:31:06 +0000
Message-ID: <608538.patch.c9b2bf9cb32b@nixpkgs.nixlore.dev>
In-Reply-To: <608538@nixpkgs.nixlore.dev>
References: <608538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608538/commits/c9b2bf9cb32b241d48005dff70bde13bdaafa431
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fhirpy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fhirpy/default.nix b/pkgs/development/python-modules/fhirpy/default.nix
index 75c4a413e65f..868f78f25987 100644
--- a/pkgs/development/python-modules/fhirpy/default.nix
+++ b/pkgs/development/python-modules/fhirpy/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = [
     aiohttp
     pytz
