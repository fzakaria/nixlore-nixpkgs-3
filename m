From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fs-s3fs: init at 1.0.0
Date: Thu, 29 Nov 2018 00:34:26 +0000
Message-ID: <50471.rc237315532@nixpkgs.nixlore.dev>
In-Reply-To: <50471.patch.fd08b98da90f@nixpkgs.nixlore.dev>
References: <50471@nixpkgs.nixlore.dev> <50471.patch.fd08b98da90f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50471#discussion_r237315532
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs-s3fs/default.nix b/pkgs/development/python-modules/fs-s3fs/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1czv67zs4sl5l3rv9l3hzn22zzzqm372lq1wlhihigir4cfyslak";
> +  };
> +
> +  propagatedBuildInputs = [ fs six boto3 ];
> +  checkInputs = [ nose ];

I'm not seeing the test being ran in the output `Ran 0 tests in 0.118s`
