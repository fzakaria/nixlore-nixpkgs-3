From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Sat, 07 Apr 2018 21:56:29 +0000
Message-ID: <38255.rc179928877@nixpkgs.nixlore.dev>
In-Reply-To: <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev> <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#discussion_r179928877
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ReParser/default.nix b/pkgs/development/python-modules/ReParser/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.4.3";
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0nniqb69xr0fv7ydlmrr877wyyjb61nlayka7xr08vlxl9caz776";
> +  };
> +

Please set `doCheck = false` and add a comment that there are no tests.
