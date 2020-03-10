From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 10 Mar 2020 21:13:00 +0000
Message-ID: <80931.rc390614917@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc390603821@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc390603821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r390614917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,62 @@
> [...]
> +    bindPort = mkOption {
> +      type = types.int;
> +      default = 53;
> +      description = "DNS listening port number.";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.lines;

Oh, that's lucky, because I just made https://github.com/NixOS/nixpkgs/pull/82208 to support exactly that (by setting lists of values)!

So you can just pass `listsAsDuplicateKeys = true` as an argument to `toKeyValue` to make this work, and change the type to `let atom = oneOf [ str int bool ]; in attrsOf (either atom (listOf atom))`
