From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: fix python loading issue
Date: Fri, 01 Mar 2019 09:50:35 +0000
Message-ID: <56495.rc261539458@nixpkgs.nixlore.dev>
In-Reply-To: <56495.rc261130573@nixpkgs.nixlore.dev>
References: <56495@nixpkgs.nixlore.dev> <56495.rc261130573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56495#discussion_r261539458
X-GitHub-Login: zimbatm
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

@dgarzon can you check this?
