From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hbmqtt: init at 0.9.1
Date: Sun, 28 Jan 2018 15:11:35 +0000
Message-ID: <34322.rc164302073@nixpkgs.nixlore.dev>
In-Reply-To: <34322.rc164268714@nixpkgs.nixlore.dev>
References: <34322@nixpkgs.nixlore.dev> <34322.rc164268714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34322#discussion_r164302073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transitions/default.nix b/pkgs/development/python-modules/transitions/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ikxsjg7vil0yhiwhiimnjzcb1ig6g6g79sdhs9v8rnrszk1mi2n";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "dill<0.2.7" dill

This is no longer a problem according to https://github.com/pytransitions/transitions/issues/286#issuecomment-361069494.
