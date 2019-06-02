From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Sun, 02 Jun 2019 05:21:53 +0000
Message-ID: <62137.rc289626543@nixpkgs.nixlore.dev>
In-Reply-To: <62137.rc289530488@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.rc289530488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r289626543
X-GitHub-Login: jtojnar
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

It is basically `python setup.py test`:

https://github.com/NixOS/nixpkgs/blob/6b1e29d42728a5ec28147c1e59bbb193c7014f3f/pkgs/development/interpreters/python/build-python-package-setuptools.nix#L34
