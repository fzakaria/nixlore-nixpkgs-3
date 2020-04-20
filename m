From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyroma: init at 2.6
Date: Mon, 20 Apr 2020 16:14:39 +0000
Message-ID: <84932.rc411508605@nixpkgs.nixlore.dev>
In-Reply-To: <84932.rc406916898@nixpkgs.nixlore.dev>
References: <84932@nixpkgs.nixlore.dev> <84932.rc406916898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84932#discussion_r411508605
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyroma/default.nix b/pkgs/development/python-modules/pyroma/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "2.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00j1j81kiipi5yppmk385cbfccf2ih0xyapl7pw6nqhrf8vh1764";
> +  };
> +
> +  buildInputs = [ docutils pygments ];

Didn't realize I needed to include `setuptools` as well.  Thanks!
