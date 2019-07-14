From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sun, 14 Jul 2019 17:59:02 +0000
Message-ID: <64692.rc303254774@nixpkgs.nixlore.dev>
In-Reply-To: <64692.patch.af412fcef480@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev> <64692.patch.af412fcef480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#discussion_r303254774
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    # specifically needed for darwin

How much of this is needed for darwin, and is it possible you can condition it on `stdenv.isDarwin`?
