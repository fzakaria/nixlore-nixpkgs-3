From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ferm
Date: Thu, 25 Aug 2016 12:25:00 +0000
Message-ID: <17908.c242367403@nixpkgs.nixlore.dev>
In-Reply-To: <17908@nixpkgs.nixlore.dev>
References: <17908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17908#issuecomment-242367403
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://reviewable.io/lgtm.png

@fpletz would you like to check it out again before I merge it?

---

Reviewed 4 of 5 files at r1.
Review status: 4 of 5 files reviewed at latest revision, 2 unresolved discussions.

---

_[nixos/modules/services/networking/ferm.nix, line 16 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/17908#-KQ0dcAiT_VJ9EZy3P8U:-KQ0dcAiT_VJ9EZy3P8V:byvvfc2) ([raw file](https://github.com/nixos/nixpkgs/blob/cdd67979040020ac819f1d01824e6b75f7d49b06/nixos/modules/services/networking/ferm.nix#L16)):_

> ``` Nix
>       ${cfg.package}/bin/ferm --noexec $out
>     '';
>   };
> ```
I was going to say this whole thing can be replaced with:
``` nix
configFile = pkgs.writeText "ferm.conf" cfg.config;
```
but I see you have an extra verification step. I see you duplicated how writeText does it. Nice.

---

_[nixos/modules/services/networking/ferm.nix, line 57 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/17908#-KQ0cl2z4zPxX94sVKmP:-KQ0cl2z4zPxX94sVKmQ:b-4pkarw) ([raw file](https://github.com/nixos/nixpkgs/blob/cdd67979040020ac819f1d01824e6b75f7d49b06/nixos/modules/services/networking/ferm.nix#L57)):_

> ``` Nix
>         ExecStart = "${cfg.package}/bin/ferm ${configFile}";
>         ExecReload = "${cfg.package}/bin/ferm ${configFile}";
>         ExecStop = "${cfg.package}/bin/ferm -F ${configFile}";
> ```
These confused me for a bit, but I get it now. I think you need to specify `Type = "oneshot"` though, based on https://github.com/MaxKellermann/ferm/blob/master/ferm.service

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17908#-:-KQ0e9lGKtA2OH9Dv6HZ:b-q7nzfx)_
