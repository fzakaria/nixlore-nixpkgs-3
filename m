From: "nalbyuites" <nalbyuites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 09:31:10 +0000
Message-ID: <53733.rc246687600@nixpkgs.nixlore.dev>
In-Reply-To: <53733.rc246674665@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.rc246674665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246687600
X-GitHub-Login: nalbyuites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "markdrago";
> +    repo = "pgsanity";
> +    sha256 = "1imdgzh0nyq43w41wr62wx25wg45fjz3azwybsla81lxxp4rlvjg";
> +    inherit rev;
> +  };
> +
> +  doCheck = false;

@Ma27 That was fully cargo-cult of me. I did not study that `check phase` variable and assumed that it would be okay to do that, as most python module derivations have it disabled -
> grep -i 'doCheck' pkgs/development/python-modules/\*/default.nix | grep -c false
881
> grep -i 'doCheck' pkgs/development/python-modules/\*/default.nix | grep -c -v false
93

Let me enable it and report back.
