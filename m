From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.progressbar2: init at 3.12.0
Date: Wed, 17 Jan 2018 00:13:28 +0000
Message-ID: <33920.rc161925220@nixpkgs.nixlore.dev>
In-Reply-To: <33920.patch.f4508a0adfe8@nixpkgs.nixlore.dev>
References: <33920@nixpkgs.nixlore.dev> <33920.patch.f4508a0adfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33920#discussion_r161925220
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "3.12.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16r21cpjvv0spf4mymgpy7hx6977iy11k44n2w9kipwg4lhwh02k";
> +  };
> +
> +  buildInputs = [ pytest ];

`pytest` belongs into `checkInputs`.
