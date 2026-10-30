From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 30 Oct 2026 15:08:04 +0000
Message-ID: <579760.rc4425119765@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.b893283acb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4425119765
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030150804.ERutdl1QJHyHAsH_spuRnwprPWZJDDGpYLQJBKr8zi8@z>

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -207,6 +421,22 @@ let
> [...]
>  
> +  /**
> +    A service script that records the user and group it actually runs as, next
> +    to its pid, then sleeps forever. Used by the identity integration test;
> +    `${sharedDir}` must be writable by the service's user. The pid file is
> +    written last, marking the identity as recorded.
> +  */
> +  identitySvc = writeShellScript "${namePrefix}-identity-svc" ''

you may need to also take into account the case of `services.userborn.enable = true;`
