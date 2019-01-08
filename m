From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 03:35:43 +0000
Message-ID: <53599.rc245869240@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245868489@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245868489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245869240
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/jsonschema.nix b/pkgs/development/python-modules/poetry/jsonschema.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    attrs
> +    pyrsistent
> +    six
> +    lockfile
> +  ] ++ lib.optional (pythonOlder "3") functools32;

I was translating from [here](https://github.com/Julian/jsonschema/blob/8cc6a5af0b5ab343707c0c71021c477651aa479b/setup.cfg#L30), and I guess it makes a difference if we ever had multiple supported python 2 versions. But if you think it looks weird I can change it.
