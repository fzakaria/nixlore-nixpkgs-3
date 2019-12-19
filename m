From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: unify virtual console options
Date: Thu, 19 Dec 2019 19:54:12 +0000
Message-ID: <71473.rc360067477@nixpkgs.nixlore.dev>
In-Reply-To: <71473.patch.a35b12ed215e@nixpkgs.nixlore.dev>
References: <71473@nixpkgs.nixlore.dev> <71473.patch.a35b12ed215e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71473#discussion_r360067477
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -0,0 +1,203 @@
> [...]
> +
> +      (mkIf cfg.earlySetup {
> +        boot.initrd.extraUtilsCommands = ''
> +          mkdir -p $out/share/consolefonts
> +          ${if substring 0 1 cfg.font == "/" then ''
> +            font="${cfg.font}"
> +          '' else ''
> +            font="$(echo ${consoleEnv}/share/consolefonts/${cfg.Font}.*)"

Should be `cfg.font`
