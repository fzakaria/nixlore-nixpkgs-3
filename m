From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 13:40:10 +0000
Message-ID: <34916.c365269294@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365269294
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.2, NixOS, 18.03.pre.e860b65 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(root): `"nixos-18.03pre127302.e860b651d6e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
which is similar to @lheckemann and @dtzWill 
and still can't reproduce @dtzWill  issue with  either https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365248112 nor https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365252434

Though I see now that `--option sanbox true` doesn't work, I should set this option in nix.conf, and now I also observe non-deterministic warning.

This kind of irreproducibility makes me sad, because Nix is all about reproducibility...
