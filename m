From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 05:45:37 +0000
Message-ID: <45730.rc214249077@nixpkgs.nixlore.dev>
In-Reply-To: <45730.patch.c49e507bbc32@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev> <45730.patch.c49e507bbc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#discussion_r214249077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratelimiter/default.nix b/pkgs/development/python-modules/ratelimiter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = [];
> +
> +  src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "5c395dcabdbbde2e5178ef3f89b568a3066454a6ddc223b76473dac22f89b4f7";
> +  };
> +
> +  prePatch = ''

Unfortunately, Python < 3.7 requires `glibcLocales` in `nativeBuildInputs` and something like `LC_ALL = "en_US.UTF-8";` in the expression. But it is still better than `sed`ing.
