From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/physlock: add suspend-then-hibernate to lockOn.suspend units
Date: Tue, 16 Jun 2020 21:29:39 +0000
Message-ID: <74589.rc441153353@nixpkgs.nixlore.dev>
In-Reply-To: <74589.patch.51e995cc055f@nixpkgs.nixlore.dev>
References: <74589@nixpkgs.nixlore.dev> <74589.patch.51e995cc055f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74589#discussion_r441153353
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/physlock.nix b/nixos/modules/services/security/physlock.nix
> @@ -105,7 +105,7 @@ in
>          wantedBy = optional cfg.lockOn.suspend   "suspend.target"
>                  ++ optional cfg.lockOn.hibernate "hibernate.target"
>                  ++ cfg.lockOn.extraTargets;
> -        before   = optional cfg.lockOn.suspend   "systemd-suspend.service"
> +        before   = optionals cfg.lockOn.suspend  [ "systemd-suspend.service" "systemd-suspend-then-hibernate.service" ]
>                  ++ optional cfg.lockOn.hibernate "systemd-hibernate.service"

I think it should be added for `lockOn.hibernate` as well then
