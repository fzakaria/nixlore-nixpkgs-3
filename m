From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Sun, 07 Jul 2019 20:45:33 +0000
Message-ID: <63692.rc300884528@nixpkgs.nixlore.dev>
In-Reply-To: <63692.rc298412734@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.rc298412734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r300884528
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/entrypoint2/default.nix b/pkgs/development/python-modules/entrypoint2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    substituteInPlace ./entrypoint2/__init__.py \
> +      --replace "except UsageError, e:" "except UsageError as e:"
> +  '';
> +
> +  propagatedBuildInputs = [ decorator ];
> +  checkInputs = [ EasyProcess nose pathpy ];
> +
> +  checkPhase = "nosetests";

FYI, it is called `runHook` instead of `runPhase` :)
