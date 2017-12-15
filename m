From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphviz download source is gone
Date: Fri, 15 Dec 2017 12:09:54 +0000
Message-ID: <32708.c351990896@nixpkgs.nixlore.dev>
In-Reply-To: <32708@nixpkgs.nixlore.dev>
References: <32708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32708#issuecomment-351990896
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should say that updating it to 

```
   src = fetchurl {
-    url = "http://www.graphviz.org/pub/graphviz/ARCHIVE/${name}.tar.gz";
-    sha256 = "08d4ygkxz2f553bxj6087da56a23kx1khv0j8ycxa102vvx1hlna";
+    url = "https://gitlab.com/graphviz/graphviz/repository/stable_release_${version}/archive.tar.gz";
+    sha256 = "0c3942x3xxa8m2gxn4sdsjj9j22w3ycr8ilb0vkqgv6q7r7pvd2r";
   };
```

didn't work: 

```
these derivations will be built:
  /nix/store/hillaw9ji5wxbcq62bid4mgffa6fhs3z-graphviz-2.40.1.drv
building path(s) '/nix/store/srcippzbd9ziyi8i0x3f75qbyzkwg3pl-graphviz-2.40.1'
building '/nix/store/hillaw9ji5wxbcq62bid4mgffa6fhs3z-graphviz-2.40.1.drv'...
unpacking sources
unpacking source archive /nix/store/vgmb4lqcl0ncizqg79xij1yrgyfhgyra-archive.tar.gz
source root is graphviz-stable_release_2.40.1-67cd2e5121379a38e0801cc05cce5033f8a2a609
setting SOURCE_DATE_EPOCH to timestamp 1482635044 of file graphviz-stable_release_2.40.1-67cd2e5121379a38e0801cc05cce5033f8a2a609/windows/ws/tools.dsw
patching sources
configuring
no configure script, doing nothing
building
sed: can't read lib/gvc/Makefile: No such file or directory
builder for '/nix/store/hillaw9ji5wxbcq62bid4mgffa6fhs3z-graphviz-2.40.1.drv' failed with exit code 2
error: build of '/nix/store/hillaw9ji5wxbcq62bid4mgffa6fhs3z-graphviz-2.40.1.drv' failed
```

I don't know why it's different than the "old" 2.40.1
