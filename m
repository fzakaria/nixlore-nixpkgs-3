From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pygal: fix build
Date: Sat, 12 Jan 2019 10:56:33 +0000
Message-ID: <53833.rc247309518@nixpkgs.nixlore.dev>
In-Reply-To: <53833.rc247309487@nixpkgs.nixlore.dev>
References: <53833@nixpkgs.nixlore.dev> <53833.rc247309487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53833#discussion_r247309518
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
> @@ -22,7 +23,19 @@ buildPythonPackage rec {
> [...]
>  
> -  buildInputs = [ flask pyquery pytest ];
> +  buildInputs = [
> +    flask
> +    pyquery
> +
> +    # Should be a check input, but upstream lists it under "setup_requires".
> +    # https://github.com/Kozea/pygal/issues/430

I don't think its worth maintaining a patch here. Is there any downside to just listing it in `buildInputs`? Its not propagated.
