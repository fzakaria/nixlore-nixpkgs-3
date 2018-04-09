From: "Rail Aliiev" <rail@mozilla.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] py3status: 3.7 -> 3.8; add pytz tzlocal deps
Date: Mon, 09 Apr 2018 03:27:29 +0000
Message-ID: <38630.patch.e1630344b0b0@nixpkgs.nixlore.dev>
In-Reply-To: <38630@nixpkgs.nixlore.dev>
References: <38630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38630/commits/e1630344b0b0a40d2d3239ed84237c67b054ec7f
X-GitHub-Login: rail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  * Bump version to 3.8
  * Add `pytz` and `tzlocal` to the dependencies in order to make the
    `clock` module work properly.
---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca7cc14f31f8..d877d64b898a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6219,16 +6219,16 @@ in {
   };
 
   py3status = buildPythonPackage rec {
-    version = "3.7";
+    version = "3.8";
     name = "py3status-${version}";
     src = pkgs.fetchFromGitHub {
       owner = "ultrabug";
       repo = "py3status";
       rev = version;
-      sha256 = "1khrvxjjcm1bsswgrdgvyrdrimxx92yhql4gmji6a0kpp59dp541";
+      sha256 = "0454g6zmhgpaag5cj16jarp9bm6h0cf9r3pbkjq2j9wa7rynp3l4";
     };
     doCheck = false;
-    propagatedBuildInputs = with self; [ requests ];
+    propagatedBuildInputs = with self; [ pytz requests tzlocal ];
     buildInputs = with pkgs; [ file ];
     prePatch = ''
       sed -i -e "s|'file|'${pkgs.file}/bin/file|" py3status/parse_config.py
