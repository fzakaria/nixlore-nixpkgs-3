From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: init at 2.1
Date: Tue, 11 Dec 2018 23:55:57 +0000
Message-ID: <51887.rc240837419@nixpkgs.nixlore.dev>
In-Reply-To: <51887.rc240836889@nixpkgs.nixlore.dev>
References: <51887@nixpkgs.nixlore.dev> <51887.rc240836889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51887#discussion_r240837419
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

Example of the `let` version: https://github.com/NixOS/nixpkgs/blob/ad3e9191d16722ea3eec32f4cd689eea730f39f6/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix#L5-L12
