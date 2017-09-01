From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] chardet: 2.3.0 -> 3.0.4
Date: Fri, 01 Sep 2017 16:39:49 +0000
Message-ID: <28858.patch.557729ab940f@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/557729ab940f44d10d6ac9f1d375ef8fc3c8c51e
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd4840778197..7637095beee9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8746,13 +8746,16 @@ in {
   };
 
   chardet = buildPythonPackage rec {
-    name = "chardet-2.3.0";
+    name = "chardet-${version}";
+    version = "3.0.4";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/c/chardet/${name}.tar.gz";
-      sha256 = "e53e38b3a4afe6d1132de62b7400a4ac363452dc5dfcf8d88e8e0cce663c68aa";
+      sha256 = "1bpalpia6r5x1kknbk11p1fzph56fmmnp405ds8icksd3knr5aw4";
     };
 
+    buildInputs = with self; [ pytest pytestrunner hypothesis ];
+
     meta = {
       homepage = https://github.com/chardet/chardet;
       description = "Universal encoding detector";
