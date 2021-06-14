From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Mon, 14 Jun 2021 12:52:11 +0000
Message-ID: <48762.rc650918836@nixpkgs.nixlore.dev>
In-Reply-To: <48762.rc230600214@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.rc230600214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r650918836
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,653 @@
> [...]
> +        description = ''
> +          Address of burp server the client should contact
> +        '';
> +      };
> +
> +      cname = mkOption {
> +        type = types.str;
> +        default = "${config.networking.hostName}-nixos";

```suggestion
        default = "${config.networking.hostName}";
```
