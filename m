From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 25 May 2020 09:15:41 +0000
Message-ID: <83474.rc429827234@nixpkgs.nixlore.dev>
In-Reply-To: <83474.patch.97fe33e99607@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.patch.97fe33e99607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r429827234
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -314,21 +314,44 @@ in
> [...]
> +                };
> +
>                  acmeService = {
>                    description = "Renew ACME Certificate for ${cert}";
> -                  after = [ "network.target" "network-online.target" ];
> +
> +                  after = [ "network.target" "network-online.target" ]
> +                    ++ acmeDnsDeps;

This dependency shouldn't be added if acme-dns isn't running on the same machine.
