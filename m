From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullmailer + service: init at 2.0
Date: Mon, 01 May 2017 11:51:22 +0000
Message-ID: <25381.rc114118949@nixpkgs.nixlore.dev>
In-Reply-To: <25381.patch.4338f096f59a@nixpkgs.nixlore.dev>
References: <25381@nixpkgs.nixlore.dev> <25381.patch.4338f096f59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25381#discussion_r114118949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
> @@ -0,0 +1,216 @@
> [...]
> +      extraGroups = singleton {
> +        name = cfg.group;
> +      };
> +    };
> +
> +    systemd.services.nullmailer = {
> +      description = "nullmailer";
> +      wantedBy = [ "network.target" ];

should be:

```
 wantedBy = [ "multi-user.target" ];
 after = [ "network.target" ];
```

otherwise it does not start after switch.
