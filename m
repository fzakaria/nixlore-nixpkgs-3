From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Sun, 02 Jun 2019 02:25:51 +0000
Message-ID: <62137.rc289624077@nixpkgs.nixlore.dev>
In-Reply-To: <62137.rc289530488@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.rc289530488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r289624077
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "10v1857kbd57s3iq5b9hb5k2ivhx5jcmjzjc0d3lw9mvl280yg86";
> +  };
> +
> +  /* with check, segmentation fault:
> +  _gtk_style_provider_private_get_settings: assertion 'GTK_IS_STYLE_PROVIDER_PRIVATE (provider)' failed

thx! Do you know what the default `checkPhase` is for Python? I think it's different from `pkgs/stdenv/generic/setup.sh`? I'm not sure how the tests are running--there are no tests I can find in [pympress repo](https://github.com/Cimbali/pympress) & `python -m unittest` does nothing, but the default `checkPhase` is somehow calling useful tests!
