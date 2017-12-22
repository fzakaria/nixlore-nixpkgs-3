From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Target suffix added to source file names when cross-compiling breaks unzip setupHook
Date: Fri, 22 Dec 2017 19:28:47 +0000
Message-ID: <32986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32986
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm currently working on bringing up my cross-compilation environment. The latest issue is that `setuptools` fails to build when cross-compiling with:

```
$ nix-build  .  -A pythonPackages.setuptools --show-trace
these derivations will be built:
  /nix/store/90kp48c5jha0mjj3cw30m3cwmkv261kw-python2.7-setuptools-36.7.1-armv7l-unknown-linux-gnueabihf.drv
building '/nix/store/90kp48c5jha0mjj3cw30m3cwmkv261kw-python2.7-setuptools-36.7.1-armv7l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/vrna2vhjpn42j9pk0ibcj01hz0nx6h1v-setuptools-36.7.1.zip-armv7l-unknown-linux-gnueabihf
zip: /nix/store/vrna2vhjpn42j9pk0ibcj01hz0nx6h1v-setuptools-36.7.1.zip-armv7l-unknown-linux-gnueabihf
do not know how to unpack source archive /nix/store/vrna2vhjpn42j9pk0ibcj01hz0nx6h1v-setuptools-36.7.1.zip-armv7l-unknown-linux-gnueabihf
builder for '/nix/store/90kp48c5jha0mjj3cw30m3cwmkv261kw-python2.7-setuptools-36.7.1-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/90kp48c5jha0mjj3cw30m3cwmkv261kw-python2.7-setuptools-36.7.1-armv7l-unknown-linux-gnueabihf.drv' failed
```
Note the name of the source archive: `vrna2vhjpn42j9pk0ibcj01hz0nx6h1v-setuptools-36.7.1.zip-armv7l-unknown-linux-gnueabihf`. The target suffix means that `unzip`'s setup hooks fails to fire:
```bash
_tryUnzip() {                                                      
    if ! [[ "$curSrc" =~ \.zip$ ]]; then return 1; fi              
    unzip -qq "$curSrc"                                            
}                                                                  
```

It's not obvious to me how best to solve this. There are several options:
1. somehow generalize the `unzip` setup hook (and others) to catch names with such suffixes
2. attach the original filename to files fetch with `fetch*` and teach the unpacker hooks to use this instead of the derivation name
2. somehow teach the splicer not to add a suffix to source archives
3. something else

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32986
