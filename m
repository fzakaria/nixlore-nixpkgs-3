From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 17:19:02 +0000
Message-ID: <80931.rc391773049@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391773049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,61 @@
> [...]
> +      type = types.port;
> +      default = 53;
> +      description = "DNS listening port number.";
> +    };
> +
> +    settings = mkOption {
> +      type = let atom = oneOf [ str int bool ];
> +      in attrsOf (coercedTo atom toList (listOf atom));

```suggestion
      type =
        let atom = oneOf [ str int bool ];
        in attrsOf (coercedTo atom toList (listOf atom));
```
