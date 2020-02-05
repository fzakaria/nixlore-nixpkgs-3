From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Iodine: ipv6 support, updates, hardening, nixos test....
Date: Wed, 05 Feb 2020 10:02:23 +0000
Message-ID: <79120.rc375160692@nixpkgs.nixlore.dev>
In-Reply-To: <79120.patch.44fd320c0f08@nixpkgs.nixlore.dev>
References: <79120@nixpkgs.nixlore.dev> <79120.patch.44fd320c0f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79120#discussion_r375160692
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iodine.nix b/nixos/modules/services/networking/iodine.nix
> @@ -35,45 +37,48 @@ in
> [...]
> +                  description = "Additional command line parameters";
> +                  example = "-l 192.168.1.10 -p 23";
> +                };
> +
> +                passwordFile = mkOption {
> +                  type = types.str;
> +                  default = "";
> +                  description = "File that contains password";

```suggestion
                  description = "Path to a file containing the password.";
```
