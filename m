From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 15:12:12 +0000
Message-ID: <54425.rc250644492@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250533104@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250533104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250644492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht/git.nix b/nixos/modules/services/misc/sr-ht/git.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +    systemd.services."git.sr.ht" = {
> +      after = [ "redis.service" "postgresql.service" "network.target" ];
> +      requires = [ "redis.service" "postgresql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      description = "git.sr.ht website service";
> +      path = with pkgs; [ (python36Packages.gunicorn.overridePythonAttrs (oldAttrs: {

Makes sense since meta-sr-ht is using `buildPythonApplication`.
