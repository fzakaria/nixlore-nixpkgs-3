From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pyamf: disable for arm
Date: Wed, 28 Aug 2019 21:22:40 +0000
Message-ID: <67656.patch.0cb02adf1514@nixpkgs.nixlore.dev>
In-Reply-To: <67656@nixpkgs.nixlore.dev>
References: <67656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67656/commits/0cb02adf151464afa9601a13a9e12995dd7b7742
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyamf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyamf/default.nix b/pkgs/development/python-modules/pyamf/default.nix
index 5ac6ef82964c..cec6f1cdf965 100644
--- a/pkgs/development/python-modules/pyamf/default.nix
+++ b/pkgs/development/python-modules/pyamf/default.nix
@@ -4,8 +4,8 @@ buildPythonPackage rec {
   pname = "PyAMF";
   version = "0.8.0";
 
-  # according to setup.py
-  disabled = isPy3k;
+  # doesn't support py2 according to setup.py, endian tests seem to fail on arm
+  disabled = isPy3k || stdenv.isAarch32 || stdenv.isAarch64;
 
   src = fetchPypi {
     inherit pname version;
