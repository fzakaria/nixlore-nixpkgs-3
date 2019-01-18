From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 09:34:04 +0000
Message-ID: <53782.rc248977000@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.bffc32260ffe@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.bffc32260ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r248977000
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1icj0fnfx47n6i33pj5gfrmd1rzpvah1jihhdhqiqx2cy9rs6x4c";
> +  };
> +
> +  # hypothesis-pytest is not needed
> +  patches = [ ./hypothesis_pytest.patch ];

I'd prefer doing this in `postPatch` using `substituteInPlace`.
Did you submit a patch upstream?
