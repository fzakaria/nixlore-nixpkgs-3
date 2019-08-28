From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verifpal: init at 0.2
Date: Wed, 28 Aug 2019 20:20:30 +0000
Message-ID: <67607.rc318773577@nixpkgs.nixlore.dev>
In-Reply-To: <67607.rc318458663@nixpkgs.nixlore.dev>
References: <67607@nixpkgs.nixlore.dev> <67607.rc318458663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67607#discussion_r318773577
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pigeon/default.nix b/pkgs/development/tools/pigeon/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mna";
> +    repo = "pigeon";
> +    rev = "f3db42a662eded7550fc7cd11605d05311dfa30f";
> +    sha256 = "1n0zqidwbqqfslrirpbqw14ylgiry6ggcp9ll4h8rf1chqwk6dhv";
> +  };
> +
> +  meta = {

I am trying to limit the scope of `with` as much as possible since it creates implicit dependencies. Also it would save 8 characters below and adds 10 characters.
