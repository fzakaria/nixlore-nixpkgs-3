From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix fallout from #46193
Date: Mon, 24 Sep 2018 22:04:44 +0000
Message-ID: <47298.r158313900@nixpkgs.nixlore.dev>
In-Reply-To: <47298@nixpkgs.nixlore.dev>
References: <47298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47298#pullrequestreview-158313900
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
~/tmp/nixpkgs/nixpkgs $ git checkout master

~/tmp/nixpkgs/nixpkgs $ nix-build nixos/release.nix -A netboot
error: attribute 'manual' missing, at /Users/samuel/tmp/nixpkgs/nixpkgs/nixos/modules/services/misc/nixos-manual.nix:57:39

~/tmp/nixpkgs/nixpkgs-PR47298 $ git show | head -n1
commit 1a6ce11518af319e6029863a7f220c071ce5b467

~/tmp/nixpkgs/nixpkgs-PR47298 $ nix-build nixos/release.nix -A netboot
these derivations will be built:
[...]
```

:+1:  sorry for not catching that in the initial merge.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
