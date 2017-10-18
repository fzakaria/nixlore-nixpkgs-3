From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meliae: init at 0.4.0
Date: Wed, 18 Oct 2017 12:07:10 +0000
Message-ID: <30508.rc145393446@nixpkgs.nixlore.dev>
In-Reply-To: <30508.patch.6daba7788495@nixpkgs.nixlore.dev>
References: <30508@nixpkgs.nixlore.dev> <30508.patch.6daba7788495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30508#discussion_r145393446
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meliae/default.nix b/pkgs/development/python-modules/meliae/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16gcgjzcjlbfarwlj18fn089bz34kzfw8varbzxsi9ma0amijrcp";
> +  };
> +
> +  checkInputs = [ cython ];

Not needed if it is already in `propagatedBuildInputs`
