From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-ost: init at 1.0.36
Date: Sat, 03 Jun 2017 01:48:21 +0000
Message-ID: <26313.rc119976062@nixpkgs.nixlore.dev>
In-Reply-To: <26313.patch.e57deab6d04d@nixpkgs.nixlore.dev>
References: <26313@nixpkgs.nixlore.dev> <26313.patch.e57deab6d04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26313#discussion_r119976062
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gh-ost/default.nix b/pkgs/tools/misc/gh-ost/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +        description = "Triggerless online schema migration solution for MySQL";
> +        homepage = https://github.com/github/gh-ost;
> +        license = licenses.mit;
> +        platforms = platforms.linux;
> +      };
> +    } // attrs');
> +in {
> +  gh-ost = generic {

I think this format of `gh-ost = generic ...` business is quite complex, when we're only likely to package one version of `gh-ost` at a time. Can you simplify to only provide one, remove the generic complexity?
