From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Mon, 24 Jul 2017 07:40:27 +0000
Message-ID: <27427.c317343530@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317343530
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 so will you merge master into staging now then?

---

I've just encountered an odd bug on staging that doesn't happen on master.
```
$ nix-build -A python.pkgs.oslo-config
these derivations will be built:
  /nix/store/96ywyrxfhl7lqi07mdjx0zqbnwcv0izj-python2.7-oslo.config-2.5.0.drv
building path(s) ‘/nix/store/wgb3i1kchx8g09qxsgg2yvyfjxpafyya-python2.7-oslo.config-2.5.0’
unpacking sources
unpacking source archive /nix/store/y7wdfdh7jfic9j1bss9v6qw32zbvgbz1-oslo.config-2.5.0.tar.gz
source root is oslo.config-2.5.0
setting SOURCE_DATE_EPOCH to timestamp 1444662971 of file oslo.config-2.5.0/setup.cfg
patching sources

builder for ‘/nix/store/96ywyrxfhl7lqi07mdjx0zqbnwcv0izj-python2.7-oslo.config-2.5.0.drv’ failed with exit code 1
error: build of ‘/nix/store/96ywyrxfhl7lqi07mdjx0zqbnwcv0izj-python2.7-oslo.config-2.5.0.drv’ failed
```
Another failure without any helpful output. Note that b087618 doesn't matter.
