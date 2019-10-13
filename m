From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elinks does not detect spidermonkey
Date: Sun, 13 Oct 2019 00:01:50 +0000
Message-ID: <71063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71063
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
elinks, although built with spidermonkey / JavaScript support enabled, fails to detect spidermonkey during its configure phase.  This is not fatal to the configure phase, so the build continues without issue, resulting in elinks without javascript support

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -E 'with import <nixpkgs>{} ; elinks.override {enableSpidermonkey = true;}' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/19.09.tar.gz`

    This shows during build that Spidermonkey is enable via `--with-spidermonkey=path`:

    ~~~
    configure flags: --prefix=/nix/store/8wdr9icpfb4l0nxln7j3m49n73p6n34j-elinks-0.12pre6 --enable-finger --enable-html-highlight --enable-gopher --enable-cgi --enable-bittorrent --enable-nntp --with-openssl=/nix/store/2xrn1gilw9b0wg8b5zcc6g1cdag17i6h-openssl-1.0.2t-dev --with-bzip2=/nix/store/r1wkf3yahalrl3387vkvmsjixk8cjkfx-bzip2-1.0.6.0.1-dev --with-perl --with-spidermonkey=/nix/store/nb3zhyv4nnv3axdsn69v9z4bwxc2pq4z-spidermonkey-38.8.0
    ~~~

    But later ...

    ~~~
    checking for SpiderMonkey (1.5 RC3a or later)... no
    ...
    Feature summary:
    ...
    ECMAScript (JavaScript) ......... no
    ~~~

2. `./result/bin/elinks -version` shows no JavaScript support; same from within elinks

**Expected behavior**
elinks should have JavaScript support enabled

**Metadata**
Output of `nix run nixpkgs.nix-info -c nix-info -m` (please note that nixpkgs below is not relevant; 19.09 release used):

 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.14, NixOS, 19.03.173481.8a30e242181 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(musteresel): `""`
 - channels(root): `"nixos-19.03.173481.8a30e242181"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71063
