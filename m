From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildkite-agent service: declarative hooks and extraConfig option
Date: Mon, 19 Feb 2018 11:33:45 +0000
Message-ID: <35129.rc169050328@nixpkgs.nixlore.dev>
In-Reply-To: <35129.patch.e552633c20db@nixpkgs.nixlore.dev>
References: <35129@nixpkgs.nixlore.dev> <35129.patch.e552633c20db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35129#discussion_r169050328
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -101,7 +197,7 @@ in
>  
>      systemd.services.buildkite-agent =
>        let copy = x: target: perms:
> -                 "cp -f ${x} ${target}; ${pkgs.coreutils}/bin/chmod ${toString perms} ${target}; ";
> +                 "${pkgs.coreutils}/bin/cp -f ${x} ${target}; ${pkgs.coreutils}/bin/chmod ${toString perms} ${target}; ";

(nitpick) Maybe we could just add coreutils to `path = cfg.runtimePackages ++ [ pkgs.coreutils]` and we don't need to hardcode them here (for readability)?
