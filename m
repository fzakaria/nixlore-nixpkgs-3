From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Fri, 03 Aug 2018 14:29:42 +0000
Message-ID: <43792.rc207562944@nixpkgs.nixlore.dev>
In-Reply-To: <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207562944
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -43,9 +44,24 @@ in with lib; {
> [...]
> +          "connection": "user=hydron password='' + cfg.password + " " + ''dbname=hydron sslmode=disable"
> +      '' + "}";
> +      
> +      defaultText = ''
> +        {
> +          "driver": "postgres",
> +          "connection": "user=hydron password='' + cfg.password + " " + ''dbname=hydron sslmode=disable"
> +      '' + "}";

The manual will prefer `defaultText` over `default`, so using the same for both doesn't do anything. You'll want to use something like `password=\${cfg.password}` to not have Nix actually insert the password. Or use `password=${options.services.hydron.password.default}`. But on second thought, it might be better to not set the default here, but instead use `mkDefault` in the config section, such that nothing is duplicated, up to you.

And what's up with the weird quotes? I'd prefer to only use one type everywhere, you can use string interpolation `foo=${foo}` as well.

Also why is this a json string now?
