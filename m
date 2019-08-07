From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 20:11:51 +0000
Message-ID: <66274.rc311741894@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311656826@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311656826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311741894
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -402,43 +506,113 @@ in {
> [...]
> +          This should not be used in production, since it's stored in
> +          the world-readable nix store. Use
> +          <option>services.gitlab.secrets.secretFile</option>
> +          instead.
> +        '';
> +      };
> +
> +      secrets.secretFile = mkOption {

Modules like this are intrinsically stateful. There is a database. There is a `stateDir`. If a sysadmin fails to backup any of the state this application generates/utilizes the application becomes useless.

I would suggest these keys are implementation details not worth bothering the sysadmin over.
