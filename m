From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump Falcon to 1.0.0, make the test dependencies optional, add the Hug framework
Date: Sun, 18 Sep 2016 20:51:31 +0000
Message-ID: <18743.rc79314770@nixpkgs.nixlore.dev>
In-Reply-To: <18743.patch.2c8b57819182@nixpkgs.nixlore.dev>
References: <18743@nixpkgs.nixlore.dev> <18743.patch.2c8b57819182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18743#discussion_r79314770
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10778,35 +10778,45 @@ in modules // {
> [...]
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/h/hug/${name}.tar.gz";
> +      sha256 = "93325e13706594933a9afb0d4f0b0748134494299038f07df41152baf6f89f4c";
> +    };
> +
> +    propagatedBuildInputs = with self; [ falcon requests2 ];
> +
> +    # tests are not shipped in the tarball

:+1:
