From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ethminer: 0.18.0-rc.0 -> 0.18.0
Date: Wed, 25 Dec 2019 14:41:51 +0000
Message-ID: <75400.rc361318557@nixpkgs.nixlore.dev>
In-Reply-To: <75400.rc361230432@nixpkgs.nixlore.dev>
References: <75400@nixpkgs.nixlore.dev> <75400.rc361230432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75400#discussion_r361318557
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -102,7 +104,7 @@ in
>        script = ''
>          ${pkgs.ethminer}/bin/.ethminer-wrapped \
>            --farm-recheck ${toString cfg.recheckInterval} \
> -          --report-hashrate \
> +          --report-hr \

Looks like they added support for both versions of this flag: `--report-hashrate` and `--report-hr`. With this flag, the program reports back to the mining pool continuously, with what it thinks the current mining rate "should" be. https://github.com/ethereum-mining/ethminer/blob/master/ethminer/main.cpp#L263 . i do think the original version is more legible and will revert this change.
