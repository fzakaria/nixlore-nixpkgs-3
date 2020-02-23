From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Sun, 23 Feb 2020 16:45:59 +0000
Message-ID: <80856.rc383019957@nixpkgs.nixlore.dev>
In-Reply-To: <80856.rc383003534@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev> <80856.rc383003534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#discussion_r383019957
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -288,8 +305,11 @@ in
> [...]
>                            ++ optionals (cfg.server != null || data.server != null) ["--server" (if data.server == null then cfg.server else data.server)];
> -                runOpts = escapeShellArgs (globalOpts ++ [ "run" ]);
> -                renewOpts = escapeShellArgs (globalOpts ++ [ "renew" "--days" (toString cfg.validMinDays) ]);
> +                certOpts = optionals data.mustStaple [ "--must-staple" ];
> +                runOpts = escapeShellArgs (globalOpts ++ [ "run" ] ++ certOpts);
> +                renewOpts = escapeShellArgs (globalOpts ++
> +                  [ "renew" "--days" (toString cfg.validMinDays) ] ++
> +                  certOpts ++ data.additionalLegoRenewFlags);

I don't really have good ideas here, other than for lego to support proper configuration files itself or something. I currently have to do

```nix
{
  # TODO: DNS validation
  security.acme = {
    email = "...";
    acceptTerms = true;
    certs = let cfg = {
      user = "nginx";
      group = "nginx";
      mustStaple = true;
    }; in {
      "emily.moe" = cfg // { extraDomains = { "patchouli.emily.moe" = null; }; };
      "mew.build" = cfg;
    };
  };
}
```

to share options between my certificates, so the current configuration model certainly isn't ideal.
