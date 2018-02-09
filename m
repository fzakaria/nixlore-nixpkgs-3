From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 14:39:25 +0000
Message-ID: <34761.rc167243660@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167243660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "rw_grim";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0aplb4zdpgbpmaw9qj0vr7qip9q5w7sl1m1lp1nc9jmjfij9i0hf";
> +  };
> +
> +  # strictly requires 1.6.5 but nix has 1.6.6 only
> +  preConfigure = "sed -i 's/1.6.5/1.6.6/' requirements.txt";

`prePatch`
I think you should rather replace `==` by `>=` to make this patch future-proof.
