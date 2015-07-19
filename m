From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: 0.3.7.2 -> 0.3.8-3
Date: Sun, 19 Jul 2015 20:46:34 +0000
Message-ID: <8819.c122706235@nixpkgs.nixlore.dev>
In-Reply-To: <8819@nixpkgs.nixlore.dev>
References: <8819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8819#issuecomment-122706235
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there is some other issue on master atm.
Trying to build:

```
nix-build -A 'pkgs.nodePackages.by-version."ascli"."0.3.0"'
```

fails:

```
npm ERR! Linux 3.18.13
npm ERR! argv "/nix/store/fz6hvh4gqvlw81zaz593hm47i5wfmivn-nodejs-0.12.7/bin/node" "/nix/store/fz6hvh4gqvlw81zaz593hm47i5wfmivn-nodejs-0.12.7/bin/npm" "--registry" "http://www.example.com" "--nodedir=/nix/store/50khl4g71xx9fjpyycrzqhgzv73l9ah6-node-sources" "install" "/tmp/nix-build-nodejs-ascli-0.3.0.drv-1/package/../build-dir/package.tgz" "--fetch-retries" "0"
npm ERR! node v0.12.7
npm ERR! npm  v2.11.3
npm ERR! code ENOTFOUND
npm ERR! errno ENOTFOUND
npm ERR! syscall getaddrinfo

npm ERR! network getaddrinfo ENOTFOUND www.example.com
npm ERR! network This is most likely not a problem with npm itself
npm ERR! network and is related to network connectivity.
npm ERR! network In most cases you are behind a proxy or have bad network settings.
npm ERR! network 
npm ERR! network If you are behind a proxy, please make sure that the
npm ERR! network 'proxy' config is set properly.  See: 'npm help config'

npm ERR! Please include the following file with any support request:
npm ERR!     /tmp/nix-build-nodejs-ascli-0.3.0.drv-1/build-dir/npm-debug.log
```

PopcornTime indirectly depends on ascli, so I get this same error when building popcorntime. I haven't figured out yet how to solve this.
