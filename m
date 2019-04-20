From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 20 Apr 2019 19:20:46 +0000
Message-ID: <55422.rc277143989@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc277140529@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc277140529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277143989
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +        default = false;
> +        description = "Enable ethminer ether mining.";
> +      };
> +
> +      recheckInterval = mkOption {
> +        type = types.int;
> +        default = 2000;
> +        description = "Interval in milliseconds to farm recheck.";

> I suggest "Interval in milliseconds between farm rechecks." or something like that instead

i do think this was changed as recommended? (s/Time/Interval/).  i will go ahead and do `s/to/between/`
