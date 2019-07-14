From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Sun, 14 Jul 2019 22:33:26 +0000
Message-ID: <60219.rc303264364@nixpkgs.nixlore.dev>
In-Reply-To: <60219.patch.1cf3257a230c@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.patch.1cf3257a230c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r303264364
X-GitHub-Login: nh2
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

Does it make sense that his is here?

Given that the `enableACME` option is in the nginx module, shouldn't that one use `wants` on the cert services instead?

It looks like this way, any webserver present in nixpkgs that might use these certs would have to add itself here.

If doing it the other way around is currently not feasible (e.g. because it would be somehow more difficult or inconvenient), can you add a comment stating so?
