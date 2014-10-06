From: "slomo" <slomo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems with maven and tomcat
Date: Mon, 06 Oct 2014 08:54:48 +0000
Message-ID: <4395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4395
X-GitHub-Login: slomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build an environment where maven and tomcat are included. But due to not so elegant builder implementations both packages endup with a /NOTICE and /LICENSE, which results in conflict.

Here is my nix expression for building the env:
```
{ }:

let
   pkgs = import <nixpkgs> { };
in
with pkgs;

{
   env = buildEnv {
    name = "test";
    paths = [
     maven
     tomcat7
    ];
  };
}
```
And this is the error occuring:
```
> nix-build 
these derivations will be built:
  /nix/store/5j05jiqsmphgpwcz5pir1q017wvk31if-test.drv
building path(s) `/nix/store/zvkg9y358zvlbxdx1c7s70syfjs84kmx-test'
[pbuilding /nix/store/zvkg9y358zvlbxdx1c7s70syfjs84kmx-test
collision between `/nix/store/4phfqzyxn0wdb84ydb4y4r8hac65b60a-apache-tomcat-7.0.55/NOTICE' and `/nix/store/c3430dm9wcfhym7jcfc431l061virvsc-apache-maven-3.2.3/NOTICE' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.
[qbuilder for `/nix/store/5j05jiqsmphgpwcz5pir1q017wvk31if-test.drv' failed with exit code 2
error: build of `/nix/store/5j05jiqsmphgpwcz5pir1q017wvk31if-test.drv' failed
```
My current quick fix is to copy the maven derivation and modifying the builder to remove those files.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4395
