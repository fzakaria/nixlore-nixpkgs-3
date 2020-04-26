From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 26 Apr 2020 16:21:21 +0000
Message-ID: <82920.rc415346082@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411208596@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411208596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r415346082
X-GitHub-Login: kolloch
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

Ok, there seem to be some valid concerns on both sides. I have some technical questions to understand our options: 

1. How would using ACME here look like? If you use ACME for your nginx certificate, could the same certificate be used for prosody? Or do we need another one?
2. If we cannot reuse the certificate, would you need to expose a bogus webserver on that hostName for the ACME process? Or would you skip that in that case? Then we would need a fallback.
3. If we reuse the certificate (see 1), does it still have any impact on our ACME quota?
4. Do we have alternative infastructure in nixpkgs to generate bogus certificates that we could use here?
