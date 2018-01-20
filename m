From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: add module
Date: Sat, 20 Jan 2018 11:57:54 +0000
Message-ID: <33151.rc162780960@nixpkgs.nixlore.dev>
In-Reply-To: <33151.rc162779337@nixpkgs.nixlore.dev>
References: <33151@nixpkgs.nixlore.dev> <33151.rc162779337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33151#discussion_r162780960
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
> @@ -0,0 +1,221 @@
> [...]
> +    environment.etc."stunnel.cfg".text = ''
> +      ${ if cfg.user != null then "setuid = ${cfg.user}" else "" }
> +      ${ if cfg.group != null then "setgid = ${cfg.group}" else "" }
> +
> +      debug = ${cfg.logLevel}
> +
> +      ${ optionalString cfg.fipsMode "fips = yes" }
> +      ${ optionalString cfg.enableInsecureSSLv3 "options = -NO_SSLv3" }

I have to admit this is quite confusing. As you can see in the [manual](https://www.stunnel.org/static/stunnel.html) and in the [example configuration](https://www.stunnel.org/config_unix.html), options prefixed by a dash get removed. This is because `NO_SSLv3` is already the default.
I was very scared of making the mistake of leaving out the dash or negating the Boolean somehow. In my option, this is an extraordinarily bad design and I'm happy there exists a Nix language to abstract it. ;)
