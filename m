From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 27 Apr 2020 09:37:01 +0000
Message-ID: <82920.rc415662319@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411208596@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411208596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r415662319
X-GitHub-Login: flokli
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

1.  There should be a very similar example in https://github.com/NixOS/nixpkgs/pull/86067#issuecomment-619586870, but that PR is missing some documentation. We should be able to reuse certificates, as long as both prosody and nginx are in a shared group (IIRC)
2.  Currently the acme module supports verification via a running webserver serving the challenge files (with support built into the `nginx` module), as well as DNS-01 verification. If people don't want to use DNS-01, adding a small vhost for the other domains that redirects to the main jitsi instance shouldn't be too complicated
3.  wrt. quotas: we currently create a new user account per key in the `security.acme` attrset. Simply adding all jitsi-related domains to `extraDomains` shouldn't add more to the quota, and we need to create a certificate for the web frontend anyways.
4.  The acme module creates a bogus certificate until real certificates have been provided. I'm not aware of any nixpkgs-wide tooling to bootstrap a CA, maybe we could use things like `easy-rsa` if we really want to.
