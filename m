From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lit: init at 0.5
Date: Wed, 08 Mar 2017 17:02:19 +0000
Message-ID: <23643.rc104966963@nixpkgs.nixlore.dev>
In-Reply-To: <23643.rc104958056@nixpkgs.nixlore.dev>
References: <23643@nixpkgs.nixlore.dev> <23643.rc104958056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23643#discussion_r104966963
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8242,6 +8242,25 @@ in {
> [...]
> +  lit = buildPythonApplication rec {
> +    version = "0.5";
> +    name = "lit-${version}";
> +
> +    disabled = isPy3k;
> +
> +    src = pkgs.fetchurl {
> +      url = "https://files.pythonhosted.org/packages/5b/a0/dbed2c8dfb220eb9a5a893257223cd0ff791c0fbc34ce2f1a957fa4b6c6f/lit-0.5.0.tar.gz";

I'm not sure how to make fetchPypi work here--all the variants AFAICT give a 404 :/. I'm pushing what I have to demonstrate.  Not sure why this package would be different than others?
