From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] requests: 2.13.0 -> 2.18.4
Date: Fri, 01 Sep 2017 16:40:04 +0000
Message-ID: <28858.patch.7ac22959d481@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/7ac22959d481deb053626342dd5d43442daa2c07
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e60dde80b36..e90583897416 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19460,14 +19460,15 @@ in {
   # use requests, not requests_2
   requests = buildPythonPackage rec {
     name = "requests-${version}";
-    version = "2.13.0";
+    version = "2.18.4";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/r/requests/${name}.tar.gz";
-      sha256 = "5722cd09762faa01276230270ff16af7acf7c5c45d623868d9ba116f15791ce8";
+      sha256 = "0zi3v9nsmv9j27d0c0m1dvqyvaxz53g8m0aa1h3qanxs4irkwi4w";
     };
 
     nativeBuildInputs = [ self.pytest ];
+    propagatedBuildInputs = with self; [ certifi chardet idna urllib3 ];
     # sadly, tests require networking
     doCheck = false;
 
