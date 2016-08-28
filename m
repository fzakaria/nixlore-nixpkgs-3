From: "mbucc" <mbucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxwidgets fails to build on OSX
Date: Sun, 28 Aug 2016 15:37:04 +0000
Message-ID: <16066.c242981261@nixpkgs.nixlore.dev>
In-Reply-To: <16066@nixpkgs.nixlore.dev>
References: <16066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16066#issuecomment-242981261
X-GitHub-Login: mbucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had wxmac installed and got this error message after building @matthewbauer's patch:

```
collision between ‘/nix/store/v937kg1xdjjdnr9pk2hn79jvqs9d12hk-wxwidgets-3.1.0/bin/wx-config’ and ‘/nix/store/8abyzj37rfxk82bdbmq48zsqsyc8in8k-wxmac-3.0.2/bin/wx-config’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/gw8cigzlbmyj56a91hmvsvqiim8y2bs1-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/gw8cigzlbmyj56a91hmvsvqiim8y2bs1-user-environment.drv’ failed
```

uninstalling wxmac worked

```
~/src/nixpkgs$ nix-env --uninstall wxmac
uninstalling ‘wxmac-3.0.2’
~/src/nixpkgs$ nix-env -i wxwidgets-3.1.0
warning: there are multiple derivations named ‘wxwidgets-3.1.0’; using the first one
installing ‘wxwidgets-3.1.0’
building path(s) ‘/nix/store/nsmdkv3bl1cias1y9qdg2dxl17fxryqc-user-environment’
created 513 symlinks in user environment
~/src/nixpkgs$ 
```
