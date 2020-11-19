From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stack-data: init at 0.0.7
Date: Thu, 19 Nov 2020 18:08:42 +0000
Message-ID: <88494.rc527094446@nixpkgs.nixlore.dev>
In-Reply-To: <88494.rc527080469@nixpkgs.nixlore.dev>
References: <88494@nixpkgs.nixlore.dev> <88494.rc527080469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88494#discussion_r527094446
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/littleutils/default.nix b/pkgs/development/python-modules/littleutils/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "littleutils";
> +  version = "0.2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0vwijrylppmk0nbddqvn527r9cg3zw8d6zk6r58hslry42jf7jp6";
> +  };
> +

Thanks! Yeah, this tiny package doesn't have any tests at all even in the source repository. I explicitly disabled the check phase and used `pythonImportsCheck` now. :+1:
