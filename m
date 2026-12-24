From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.twine: skip test broken by readme-renderer update
Date: Thu, 24 Dec 2026 09:42:03 +0000
Message-ID: <606832.patch.678ebcd6ffe0@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/678ebcd6ffe0690c5138559d913c613644973f38
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094203._WpdEpd9_wgJL6iBokKj3F2CpWlFmjp9yj35dJAeZdM@z>

(cherry picked from commit 057b48f00a0328cbdbb96a4dd2661b90fda9f7e1)
---
 pkgs/development/python-modules/twine/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/twine/default.nix b/pkgs/development/python-modules/twine/default.nix
index 777fd563ffc3..38e5f06f60d6 100644
--- a/pkgs/development/python-modules/twine/default.nix
+++ b/pkgs/development/python-modules/twine/default.nix
@@ -58,6 +58,8 @@ buildPythonPackage rec {
   disabledTests = [
     # docutils 0.23 string changes
     "test_fails_rst_syntax_error"
+    # https://github.com/pypa/twine/issues/1385
+    "test_fails_rst_no_content"
   ];
 
   pythonImportsCheck = [ "twine" ];
