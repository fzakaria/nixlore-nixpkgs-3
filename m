From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: init at 2.1
Date: Tue, 11 Dec 2018 23:53:22 +0000
Message-ID: <51887.rc240836889@nixpkgs.nixlore.dev>
In-Reply-To: <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
References: <51887@nixpkgs.nixlore.dev> <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51887#discussion_r240836889
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "NASA-SW-VnV";
> +    repo = name;
> +    rev = "v${version}";
> +    sha256 = "09nf47hpk5w5az4c0hcr5hhwvpz8zg1byyg185542cpzbq1xj8cb";
> +  };
> +
> +  python = python3.withPackages (ps: [ ps.pygments ]);

I'd prefer this in a `let` rather than in the `mkDerivation` arguments. I got confused reading it wondering why `mkDerivation` would need a `python`, before I realised it was just here so it could be used as a build input.
