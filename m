From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Thu, 17 Jan 2019 10:36:13 +0000
Message-ID: <54083.rc248617474@nixpkgs.nixlore.dev>
In-Reply-To: <54083.patch.ab982ef4b19e@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev> <54083.patch.ab982ef4b19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#discussion_r248617474
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -32,6 +32,24 @@ in
> [...]
> +    environment.extraSetup = optionalString cfg.enable ''
> +      if [ -d  $out/share/gsettings-schemas/ ]; then
> +        # Create the standard schemas directory
> +        mkdir -p $out/share/glib-2.0/schemas
> +
> +        # symlink any schema files to the standard schema directory
> +        for d in $out/share/gsettings-schemas/*; do
> +          # Force symlink, in case there's duplicates

```suggestion
          # Force symlink, in case there are duplicates
```
