From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch-extras: init at 0.2
Date: Fri, 10 Feb 2017 06:15:20 +0000
Message-ID: <22166.rc100476642@nixpkgs.nixlore.dev>
In-Reply-To: <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
References: <22166@nixpkgs.nixlore.dev> <22166.patch.8616c0d39194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22166#discussion_r100476642
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/tsearch_extras/default.nix b/pkgs/servers/sql/postgresql/tsearch_extras/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zulip";
> +    repo = "tsearch_extras";
> +    rev = "560e6748bd7cfcea98efd412ca80f08cff890f9c";
> +    sha256 = "1ivg9zn7f1ks31ixxwywifwhzxn6py8s5ky1djyxnb0s60zckfjg";
> +  };
> +
> +  buildInputs = [ postgresql pkgconfig ];

`pkgconfig` can be specified in `nativeBuildInputs`
