From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Fri, 28 Jun 2019 02:01:20 +0000
Message-ID: <63863.rc298429433@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298295439@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298295439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298429433
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,119 @@
> [...]
> +          If this option is set, <option>config</option> will be ignored.
> +        '';
> +      };
> +
> +      config = mkOption {
> +        type = str;
> +        default = "";
> +        description = ''

What do you think of adding to the description a suggestion to use `nix-shell -p yggdrasil --run "yggdrasil -genconf"` to see what the available options are?
