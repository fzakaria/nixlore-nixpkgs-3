From: "Stanley Chan" <schan@lostsanctum.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] libyaml: 0.2.6 -> 0.2.7
Date: Sun, 27 Dec 2026 00:46:15 +0000
Message-ID: <607833.patch.3301ae27f1a3@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/3301ae27f1a34c51bd103439ccc0775c663106a3
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
