From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: log to systemd journal, expose wrapper
Date: Wed, 24 Apr 2019 01:37:09 +0000
Message-ID: <50333.rc277928412@nixpkgs.nixlore.dev>
In-Reply-To: <50333.patch.7a36c96b16c1@nixpkgs.nixlore.dev>
References: <50333@nixpkgs.nixlore.dev> <50333.patch.7a36c96b16c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50333#discussion_r277928412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -251,19 +273,13 @@ in
> [...]
> +        Type      = "simple";
>          RuntimeDirectory = "murmur";
> -        PIDFile   = cfg.pidfile;
>          Restart   = "always";
>          User      = "murmur";
> -        ExecStart = "${pkgs.murmur}/bin/murmurd -ini ${configFile}";
> +        ExecStart = "${cli-wrapper}/bin/murmurd-service -fg";
>          PermissionsStartOnly = true;

I know https://github.com/NixOS/nixpkgs/pull/56265 isn't related to this PR at all... but would you be willing to do me a solid and remove `PermissionsStartOnly = true;` in an extra commit here? It looks like the only other things to do would be to add `StateDirectory = "murmur";` and remove the call to `createHome = true;` and you would be good to go...
