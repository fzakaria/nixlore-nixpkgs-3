From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 12:46:54 +0000
Message-ID: <71092.rc334464031@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#discussion_r334464031
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/arion/arion.nix b/pkgs/applications/virtualization/arion/arion.nix
> @@ -0,0 +1,50 @@
> +{ pkgs ? import ./. {}
> +, arion-compose
> +, arion-compose-eval-src
> +}:

The same thing here about turning this into a `callPackage`-style package.

The current way it is written, it is not obvious that `arion` depends on things like `justStaticExecutables`, `overrideCabal`, `docker-compose`, `makeWrapper`, etc.  It would also be more difficult for someone to override those arguments, since they are taken directly from `pkgs`.
