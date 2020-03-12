From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 14:44:06 +0000
Message-ID: <80931.rc391670307@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc390603821@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc390603821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391670307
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

Correction: In order for lists to work, the type needs to be
```nix
let atom = oneOf [ str int bool ];
in attrsOf (coercedTo atom toList (listOf atom))
```

Otherwise assigning `settings.bind = ":53"` and `settings.bind = [ ":52" ]` would give an error that the option is assigned multiple times (because a string and an int can't be merged).
