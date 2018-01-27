From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hbmqtt: init at 0.9.1
Date: Sat, 27 Jan 2018 10:11:22 +0000
Message-ID: <34322.rc164268714@nixpkgs.nixlore.dev>
In-Reply-To: <34322.patch.2474e6e212ac@nixpkgs.nixlore.dev>
References: <34322@nixpkgs.nixlore.dev> <34322.patch.2474e6e212ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34322#discussion_r164268714
X-GitHub-Login: andir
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

Would you mind pinging upstream about this?
This seems to have been introduced with https://github.com/pytransitions/transitions/commit/19ec2abbe2c786156962860a00ee74e41f6f06ef and since then forgotten?
Are we not seeing the same issues for some reason?
