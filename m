From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: fix dconf db installation
Date: Fri, 24 Apr 2020 01:49:17 +0000
Message-ID: <85892.rc414235398@nixpkgs.nixlore.dev>
In-Reply-To: <85892.patch.a71dc0b27e82@nixpkgs.nixlore.dev>
References: <85892@nixpkgs.nixlore.dev> <85892.patch.a71dc0b27e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85892#discussion_r414235398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -22,18 +33,22 @@ in
> [...]
> +        description = "Set of dconf profile files, installed at <literal>/etc/dconf/profiles/name<literal>.";
>          internal = true;
>        };
> 
> +      packages = mkOption {
> +        type = types.listOf types.package;
> +        default = [];
> +        description = "A list of packages which provide dconf profiles and databases in <literal>$out/etc/dconf</literal>.";

Not always the out output.
```suggestion
        description = "A list of packages which provide dconf profiles and databases in <filename>/etc/dconf</filename>.";
```
