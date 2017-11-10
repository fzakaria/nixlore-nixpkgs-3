From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: do not know how to unpack source archive ...
Date: Fri, 10 Nov 2017 02:39:04 +0000
Message-ID: <31464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31464
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to integrate luarocks and nix to manage lua packages. Thus I try to download "*.src.rock" files which are zip files that contains a tar.gz + the lua *.rockspec.

For instance doing
```
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index f233ae43ad1..00d8eb16896 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -528,7 +528,8 @@ let
     version = "0.12";
 
     src = fetchurl {
-      url = "http://www.inf.puc-rio.br/~roberto/lpeg/${name}.tar.gz";
+      url="https://luarocks.org/manifests/gvvaughan/lpeg-1.0.1-1.src.rock";
+      # url = "http://www.inf.puc-rio.br/~roberto/lpeg/${name}.tar.gz";
       sha256 = "0xlbfw1w7l65a5qhnx5sfw327hkq1zcj8xmg4glfw6fj9ha4b9gg";
     };
 

```
followed by `nix-env -iA lua52Packages.lpeg -f ~/nixpkgs --show-trace` outputs
```
building path(s) ‘/nix/store/9vjdyj1vqnrcbb4b1gkfsjsdxrnws7hn-lua5.2-lpeg-0.12’
unpacking sources
unpacking source archive /nix/store/pgsjjr7b3v9axhg951qq8b2ak1y8r94i-lpeg-1.0.1-1.src.rock
do not know how to unpack source archive /nix/store/pgsjjr7b3v9axhg951qq8b2ak1y8r94i-lpeg-1.0.1-1.src.rock
builder for ‘/nix/store/srxxawnyc4619lzl0058lcpsbz43i2sp-lua5.2-lpeg-0.12.drv’ failed with exit code 1

```
As recommende on #nixos I tried using the name component of fetchzip to no avail. Apparently I could redefine an unpackCmd to bypass this but I don't get why the unzip fails, I wish there was a clearer error.
$ file lpeg-1.0.1-1.src.rock gives `lpeg-1.0.1-1.src.rock: Zip archive data, at least v2.0 to extract`

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.8, NixOS, 18.03.git.eafd703 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(teto): `""`
 - channels(root): `"nixos-unstable-18.03pre118381.4068703502, nixos-18.03pre118381.4068703502"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31464
