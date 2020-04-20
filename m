From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 10:06:37 +0000
Message-ID: <82920.rc411254854@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411208596@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411208596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411254854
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

I would strongly recommend _against_ using ACME unless you have a pressing need to. For a single-host setup, setting up the nginx host and requesting certificates for `auth.${hostName}` is totally unnecessary.

For people who really need ACME, it could be provided, but I would want to keep something like this as the default.
