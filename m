From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: fix python loading issue
Date: Thu, 28 Feb 2019 10:23:50 +0000
Message-ID: <56495.rc261130573@nixpkgs.nixlore.dev>
In-Reply-To: <56495.patch.a01c7a30221d@nixpkgs.nixlore.dev>
References: <56495@nixpkgs.nixlore.dev> <56495.patch.a01c7a30221d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56495#discussion_r261130573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
> @@ -1,24 +1,35 @@
> [...]
> -      description = "Python Development Workflow for Humans";
> -      license = licenses.mit;
> -      platforms = platforms.all;
> -      maintainers = with maintainers; [ berdario ];
> -    };
> -  }
> +  makeWrapperArgs = [
> +    "--set PYTHONPATH \"$PYTHONPATH\""

I suppose `pipenv` or `virtualenv` will unset `PYTHONPATH` after creating an env?
