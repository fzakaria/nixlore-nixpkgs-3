From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Mon, 20 Oct 2025 18:19:21 +0000
Message-ID: <453923.rc2445769861@nixpkgs.nixlore.dev>
In-Reply-To: <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev> <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#discussion_r2445769861
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251020181921.bbj9JhuJD9_2ptKAhvZhxhF5YpElenbecw_H9GQpAG4@z>

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -575,24 +575,18 @@ rec {
>        '';
>      };
>  
> +  # Wrapper around `streamLayeredImage` to build an image from the result.
> +  #
> +  # Deprecated. Use `streamLayeredImage` and `writeImageStream` instead.

Nit: Use `and` or `+` consistently in both deprecation notices (up to you which one. I used `+` in the original commits).
