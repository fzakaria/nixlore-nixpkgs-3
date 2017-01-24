From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio update
Date: Tue, 24 Jan 2017 01:09:29 +0000
Message-ID: <22032.rc97454915@nixpkgs.nixlore.dev>
In-Reply-To: <22032.rc97341625@nixpkgs.nixlore.dev>
References: <22032@nixpkgs.nixlore.dev> <22032.rc97341625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22032#discussion_r97454915
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -67,12 +92,68 @@ in
> [...]
> +      lan = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Game will be broadcast on LAN.
> +        '';
> +      };
> +      username = mkOption {

I suppose it's fine to leave them independent for now, since the nixpkgs one is used only to fetch the tarball and may eventually disappear. It does have the advantage of not being world-readable, however.

Anyway, we can sort it out later; the PR looks okay to me for a merge, as it is now.
