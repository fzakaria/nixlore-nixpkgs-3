From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 16:53:31 +0000
Message-ID: <53782.rc249113574@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc248977000@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc248977000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r249113574
X-GitHub-Login: jbaum98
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

I opened a PR, but I actually realized that it's building without the patch.
