From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serverlessrepo: init at 0.1.8
Date: Mon, 08 Apr 2019 06:51:33 +0000
Message-ID: <59072.rc272904306@nixpkgs.nixlore.dev>
In-Reply-To: <59072.patch.0d1ec03d1a3e@nixpkgs.nixlore.dev>
References: <59072@nixpkgs.nixlore.dev> <59072.patch.0d1ec03d1a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59072#discussion_r272904306
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    boto3
> +    pyyaml
> +  ];
> +
> +  checkInputs = [ pytest mock ];

Probably should run these with `pytest tests` in `checkPhase`.
