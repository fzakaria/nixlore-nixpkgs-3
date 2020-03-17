From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Tue, 17 Mar 2020 16:40:46 +0000
Message-ID: <82353.rc393817212@nixpkgs.nixlore.dev>
In-Reply-To: <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev> <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#discussion_r393817212
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -64,6 +66,10 @@ in {
>        default = false;
>        description = "Use https for generated links.";
>      };
> +    package = mkOption {
> +      type = types.package;
> +      description = "Which package to use for the Nextcloud instance.";
> +    };

```suggestion
    relatedPackages = [ "nextcloud17" "nextcloud18" ];
    };
```
RHS can probably be extracted from `pkgs`.
