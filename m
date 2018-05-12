From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 04:25:57 +0000
Message-ID: <40391.rc187763920@nixpkgs.nixlore.dev>
In-Reply-To: <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187763920
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2843,20 +2843,39 @@ in {
> [...]
> +    src = self.fetchPypi {
> +      inherit pname version;
> +      sha256 = "0a9in1jfv9ssxhckl6sasw45bhm762y2r5ikgb2pk2g8yqdc6z64";
>      };
>  
> -    buildInputs = with self; [ mock nose ];
> -    propagatedBuildInputs = with self; [ gitdb ];
> +    buildInputs = with self; [ mock nose ddt ];

`checkInputs`
