From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 22:34:33 +0000
Message-ID: <53599.rc245821799@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.8aa6c116f21c@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.8aa6c116f21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245821799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clikit/default.nix b/pkgs/development/python-modules/clikit/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    pylev pastel
> +  ] ++ lib.optional (isPy27 || isPy34) typing
> +    ++ lib.optional isPy27 enum34;
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/sdispater/poetry;

Probably a copy error here, see https://github.com/sdispater/clikit
