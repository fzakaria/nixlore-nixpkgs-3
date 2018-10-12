From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: More flexible module, cleanups
Date: Fri, 12 Oct 2018 14:52:56 +0000
Message-ID: <45470.rc224812549@nixpkgs.nixlore.dev>
In-Reply-To: <45470.patch.81c3ae949281@nixpkgs.nixlore.dev>
References: <45470@nixpkgs.nixlore.dev> <45470.patch.81c3ae949281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45470#discussion_r224812549
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -0,0 +1,300 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    services.znc = {
> +      configFile = mkDefault (pkgs.writeText "znc-generated.conf" semanticString);
> +      config = {
> +        Version = (builtins.parseDrvName pkgs.znc.name).version;
> +        Listener.l.Port = mkDefault 5000;
> +        Listener.l.SSL = mkDefault true;

The default for ZNC is to not use SSL, so I explicitly set the default here to turn it on, consistent with the defaults in the old-style config.
