From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] VictoriaMetrics: init at v1.32.5, add module, tests
Date: Thu, 23 Jan 2020 21:57:39 +0000
Message-ID: <78038.rc370376583@nixpkgs.nixlore.dev>
In-Reply-To: <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
References: <78038@nixpkgs.nixlore.dev> <78038.patch.4b7d28b0f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78038#discussion_r370376583
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -0,0 +1,70 @@
> [...]
> +              ${lib.escapeShellArgs cfg.extraOptions}
> +        '';
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +
> +      postStart =
> +        let
> +          bindAddr = (ba: if lib.hasPrefix ":" ba then "127.0.0.1${ba}" else "${ba}")(toString cfg.http);

Then I suggest this refactor here:

```suggestion
          bindAddr = optionalString (lib.hasPrefix ":" cfg.listenAddress) "127.0.0.1" + cfg.listenAddress;
```
