From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move pluggy to separate module
Date: Thu, 07 Dec 2017 13:15:31 +0000
Message-ID: <32392.rc155516727@nixpkgs.nixlore.dev>
In-Reply-To: <32392.patch.9a97af098370@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev> <32392.patch.9a97af098370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392#discussion_r155516727
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "7f8ae7f5bdf75671a718d2daf0a64b7885f74510bcd98b1a0bb420eb9a9d0cff";
> +  };
> +
> +  checkInputs = stdenv.lib.optionals doCheck [ pytest ];

`stdenv.lib.optionals doCheck` is exactly what `checkInputs` already does. So remove this line.
