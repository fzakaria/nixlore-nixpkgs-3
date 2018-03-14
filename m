From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Wed, 14 Mar 2018 12:30:32 +0000
Message-ID: <34361.rc174442321@nixpkgs.nixlore.dev>
In-Reply-To: <34361.patch.2217c706d48d@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev> <34361.patch.2217c706d48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r174442321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/doitlive/default.nix b/pkgs/tools/misc/doitlive/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sloria";
> +    repo = "doitlive";
> +    rev = "${version}";
> +    sha256 = "1y1v7f64fhykm7p9yp1ymx1gj6s8qzcq6ygyf3fzwrvw2jjf3n93";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ pkgs.which click ];

1. `which` should be an argument, not `pkgs`.
2. Is `which` called by doitlive? In that case, I think it's better to patch the sources or add `makeWrapperArgs = ["--prefix PATH : ${which}/bin"];`
