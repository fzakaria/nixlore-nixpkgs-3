From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 31 Aug 2018 05:37:28 +0000
Message-ID: <44086.rc214248146@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.8646d2a2bb0b@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.8646d2a2bb0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r214248146
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-env/default.nix b/pkgs/development/python-modules/pytest-env/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.6.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1hl0ln0cicdid4qjk7mv90lw9xkb0v71dlj7q7rn89vzxxm9b53y";
> +  };
> +
> +  propagatedBuildInputs = [ pytest ];

Don't propagate `pytest`, it's a special case. Plugins should only use it for build time of itself.
