From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.future: 0.15.2 -> 0.16.0
Date: Tue, 30 May 2017 10:24:54 +0000
Message-ID: <26220.rc119063114@nixpkgs.nixlore.dev>
In-Reply-To: <26220.patch.e6b65c04fa97@nixpkgs.nixlore.dev>
References: <26220@nixpkgs.nixlore.dev> <26220.patch.e6b65c04fa97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26220#discussion_r119063114
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future/default.nix b/pkgs/development/python-modules/future/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1nzy1k4m9966sikp0qka7lirh8sqrsyainyf8rk97db7nwdfv773";
> +  };
> +
> +  propagatedBuildInputs = lib.optionals isPy26 (with pkgs.pythonPackages; [ importlib argparse ]);

We are not going to use the package set, but we're going to pass in the individual requirements. Therefore, in the top, you can add the parameters importlib and argparse and remove here `with pkgs.pythonPackages; `
