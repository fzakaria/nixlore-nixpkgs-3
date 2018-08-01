From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 01 Aug 2018 06:20:51 +0000
Message-ID: <42838.c409462359@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-409462359
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to the advice on https://discourse.nixos.org/t/use-lib-types-system-to-merge-attrsets-without-the-module-system/534/10, I managed to use the module system to merge structured configs. I renamed the pull request so that it focuses on this aspect only. It seems to work for basic things (linux_latest) but I am sure I've broken things in other places.

I tried to preserve the current api (`option no`; `whenOlder "4.3" yes` etc) but there are a few difficulties. Each kernel option is now a kernelItem submodule of the form https://github.com/NixOS/nixpkgs/pull/42838/files#diff-810dcf1e9edefca0d59fd0b90d11242bR30 .

One problem is for the "freeform" options like currently
`MMC_BLOCK_MINORS   = "32";`
I could preprocess (slow) the structured config to convert the "32" into a submodule ` { answer = "32";}`
so I preferred to write instead `MMC_BLOCK_MINORS   = freeform "32"; # equivalent to { answer = "32"} ` but I wonder if `MMC_BLOCK_MINORS.answer  = "32";` is better ?
It might be best (to allow for further checking) to distinguish between freeform answers (type = types.str) and  tristate values (types.enum [ "y" "n" "m"])

I've converted the items of the form
      `B43_PCMCIA = option (whenOlder "4.4" yes); `
to 
      ` B43_PCMCIA = whenOlder "4.4" (option yes);`
with the whenOlder now being a `mkIf`. I suspect this can be a problem for some kernels. I will need to tackle that too.
