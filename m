From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Sun, 14 Jul 2019 22:43:03 +0000
Message-ID: <60219.rc303264649@nixpkgs.nixlore.dev>
In-Reply-To: <60219.rc303264364@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.rc303264364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r303264649
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -221,82 +199,32 @@ in
>                    description = "Renew ACME Certificate for ${cert}";
>                    after = [ "network.target" "network-online.target" ];
>                    wants = [ "network-online.target" ];
> +                  wantedBy =
> +                    lib.optionals config.services.nginx.enable  [ "nginx.service" ] ++

Also see discussion above. I was planning to do this but forgot. Thanks for reminding me
