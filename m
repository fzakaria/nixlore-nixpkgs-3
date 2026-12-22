From: "Stanley Chan" <schan@lostsanctum.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyaml: 0.2.6 -> 0.2.7
Date: Tue, 22 Dec 2026 01:06:36 +0000
Message-ID: <605792.patch.970603bdc83f@nixpkgs.nixlore.dev>
In-Reply-To: <605792@nixpkgs.nixlore.dev>
References: <605792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605792/commits/970603bdc83f991ec4e657c06346522d2610b471
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222010636.MSSicHJYNmzTN9enmlKczYY39YS2gd46MKhYD_Rz0a4@z>

0.2.6 bumped YAML_AGE from 0 to 1 while leaving YAML_CURRENT at 2,
dropping the shared library SONAME from libyaml-0.so.2 to
libyaml-0.so.1 (yaml/libyaml#374):

```
$ ls ./result/lib
libyaml-0.so.1  libyaml-0.so.1.1.10  libyaml.la  libyaml.so
```

0.2.7 restores the libyaml-0.so.2 SONAME (yaml/libyaml#375):

```
$ ls ./result/lib
libyaml-0.so.2  libyaml-0.so.2.0.11  libyaml.la  libyaml.so
$ readelf -d ./result/lib/libyaml-0.so.2 | grep SONAME
 0x000000000000000e (SONAME)             Library soname: [libyaml-0.so.2]
```

Assisted-by: gemini-4-neon:high oh-my-pi
Signed-off-by: Stanley Chan <schan@lostsanctum.dev>
(cherry picked from commit 3301ae27f1a34c51bd103439ccc0775c663106a3)
---
 pkgs/by-name/li/libyaml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libyaml/package.nix b/pkgs/by-name/li/libyaml/package.nix
index c36f73351181..96384ff6de48 100644
--- a/pkgs/by-name/li/libyaml/package.nix
+++ b/pkgs/by-name/li/libyaml/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libyaml";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "yaml";
     repo = "libyaml";
     rev = finalAttrs.version;
-    sha256 = "sha256-XhjyTxPoGiPcUdE1xATaLExSGx0/hzqhA7XxPqEIBi4=";
+    sha256 = "sha256-mcCXpkiiZLQd7ruzKacIHIWh8WiNcdOgWEE4JZk7Ghw=";
   };
 
   outputs = [
