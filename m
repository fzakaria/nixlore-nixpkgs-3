From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Fri, 20 Sep 2019 20:55:20 +0000
Message-ID: <67243.rc326799754@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r326799754
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dynomite.nix b/nixos/tests/dynomite.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta.maintainers = [ lib.maintainers.Scriptkiddi ];
> +
> +  machine =
> +    { ... }:
> +    {
> +      virtualisation.memorySize = 1024;
> +      environment.systemPackages = with pkgs; [ redis dynomite ];
> +      services.redis.enable = true;

This shouldn't be needed with the automatic local redis detection
