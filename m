From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 28 Dec 2018 22:17:38 +0000
Message-ID: <44086.rc244418296@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc244166748@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc244166748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244418296
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +      repo = "paperless";
> +      rev = version;
> +      sha256 = "160idy0vwzkb134axkiyj3yf85cgwggz0846w99fb7nckhx7v51m";
> +    };
> +
> +    inherit python;
> +
> +    runtimePackages = with python.pkgs; [

**Edit**:
I think the attrs should still be accessible (example: `nix run 'nixpkgs.paperless.pythonCheckEnv' -c pytest /my/dev-paperless`), so I've put them in `passtrhu`: https://github.com/NixOS/nixpkgs/pull/44086/commits/a119aade30243d77eecf51562907b93cde242d7e
