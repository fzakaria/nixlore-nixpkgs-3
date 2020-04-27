From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 27 Apr 2020 14:33:53 +0000
Message-ID: <82920.rc415865285@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411208596@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411208596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r415865285
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +        if [ ! -f ${cfg.hostName}.crt ]; then
> +          export PATH=$PATH:${pkgs.openssl.bin}/bin
> +          rm -f {,auth.}${cfg.hostName}.{crt,key,cnf}
> +          # not sure this one is even used but it avoids some errors in logs
> +          echo | ${config.services.prosody.package}/bin/prosodyctl cert generate ${cfg.hostName}
> +          # used for jicofo<->prosody user connection
> +          echo | ${config.services.prosody.package}/bin/prosodyctl cert generate auth.${cfg.hostName}
> +        fi

@kolloch I'd be fine with reusing the certificate, which would give you a certificate for `${hostName}`. That would still leave you with the `auth.${hostName}` certificate. None of the Prosody hostnames are public-facing, but `auth.${hostName}` also is not an nginx vHost and also does not have to be a public DNS entry at _all_.

Setting up the re-use for just `${hostName}` means you're using ACME for one hostname and generating and managing a self-signed cert for another hostname.

Using ACME for both requires all users to have a DNS entry for `auth.${hostName}` and a virtualHost entry in nginx that's just an ACME shim, all for a certificate that no server the user doesn't control will ever see, and in most cases a certificate that no other server than the one it's generated on will ever see.

I still don't see the point, to be honest. I think it's a bad idea to have any ACME-related functionality as a default because it would require the certificate's key to be readable by both nginx and prosody, and it would require the administrator to set up an additional DNS entry, both for no benefit other than "it's slightly cleaner on the implementation side."

If it's available as an option, sure I guess, but I would never want to use it.
