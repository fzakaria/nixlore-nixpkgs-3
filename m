From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.tweepy: 2.3.0 -> 3.5.0
Date: Sun, 10 Jan 2016 04:45:34 +0000
Message-ID: <12286.patch.58c2eceb4b6c@nixpkgs.nixlore.dev>
In-Reply-To: <12286@nixpkgs.nixlore.dev>
References: <12286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12286/commits/58c2eceb4b6c75a1317bb59d3a972e56c2e121f9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c33925a4442..34f6363bedd4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19364,14 +19364,15 @@ in modules // {
   });
 
   tweepy = buildPythonPackage (rec {
-    name = "tweepy-2.3.0";
-    disabled = isPy3k;
+    name = "tweepy-3.5.0";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/t/tweepy/${name}.tar.gz";
-      md5 = "065c80d244360988c61d64b5dfb7e229";
+      sha256 = "0n2shilamgwhzmvf534xg7f6hrnznbixyl5pw2f5a3f391gwy37h";
     };
 
+    propagatedBuildInputs = with self; [ six requests_oauthlib ];
+
     meta = {
       homepage = "https://github.com/tweepy/tweepy";
       description = "Twitter library for python";
