From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Sun, 11 Feb 2018 15:55:37 +0000
Message-ID: <33898.c364761811@nixpkgs.nixlore.dev>
In-Reply-To: <33898@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#issuecomment-364761811
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this and only checked the sort, it might be not be the sort itself but some other part.
Moving this sorting to the build should work, that way it will be sorted nicely for both the manual and manpages. But adding a flag that's only enabled for the manual also works as a workaround.

```
$ nix-build pkgs/top-level/release.nix -A metrics
$ grep .lapp result/nix-support/hydra-metrics
nixos.lapp.time 1.21916 s
nixos.lapp.maxresident 455256 KiB
nixos.lapp.allocations 273427272 B
nixos.lapp.values 4435159
```
