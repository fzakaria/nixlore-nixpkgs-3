From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow nixos-rebuild (1h+) for XMonad
Date: Tue, 23 Jan 2018 23:39:42 +0000
Message-ID: <34208.c359969683@nixpkgs.nixlore.dev>
In-Reply-To: <34208@nixpkgs.nixlore.dev>
References: <34208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34208#issuecomment-359969683
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Chris,

for some reason you are building GHC. That package needs some time, even
on the build farm. On the NixOS hydra, it took 2 hours recently.

https://hydra.nixos.org/build/67751340

You could let that run through, it will eventually result in a working
system (unless your RAM is too small to build it).

Question is now, why do you need to build GHC? Do you overwrite it in
your config?

Best,
Justin

Quoting Chris Stryczynski (2018-01-24 00:05:38)
> ## Issue description
> I've installed Nixos about 6 months ago or so, a week ago I tried running `nixos-rebuild --upgrade switch`  and I swear it got to nearly an hour and was still not done.
> 
> I've run it again today, about 30 minutes have passed (and still going...) the output can be viewed here: https://github.com/chrissound/nixconfig/blob/master/stderrnix.txt
> 
> How can I diagnose why this is taking so long? 
> 
> My nix configuration files can also be found in that repo. In addition I also have installed many programs via `nix-env -i example` - if this potentially has any impact?
> 
> 
> ```
> nix-shell -p nix-info --run "nix-info -m" --show-trace
> error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘shell’ at /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/pkgs/build-support/trivial-builders.nix:7:14:
> while evaluating ‘optionals’ at /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/lib/lists.nix:185:21, called from /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/pkgs/stdenv/generic/default.nix:271:16:
> while evaluating ‘chooseDevOutputs’ at /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/lib/attrsets.nix:463:22, called from /nix/store/fpvbcxgqirhzb131gkqy7y0ay29dbpqz-nixos-17.03.1947.d77e0969a78/nixos/pkgs/stdenv/generic/default.nix:228:22:
> undefined variable ‘nix-info’ at (string):1:66
> ```
> 
> -- 
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/34208
