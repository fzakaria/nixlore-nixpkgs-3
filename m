From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Thu, 12 Jul 2018 14:09:20 +0000
Message-ID: <43388.rc202048680@nixpkgs.nixlore.dev>
In-Reply-To: <43388.rc202045594@nixpkgs.nixlore.dev>
References: <43388@nixpkgs.nixlore.dev> <43388.rc202045594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388#discussion_r202048680
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -29,25 +29,25 @@ let
> [...]
> -          then [ pythonPackages.neovim_gui ]
> -          else [ pythonPackages.neovim ]
> -      ) ++ extraPythonPackages ++ pluginPythonPackages;
> -    ignoreCollisions = true;
> -  };
> +  pythonEnv = pythonPackages.python.withPackages(ps:
> +        (if withPyGUI then [ ps.neovim_gui ] else [ ps.neovim ])
> +        ++ (extraPythonPackagesFun ps) ++ pluginPythonPackages);

Hum I think it still works, but indeed adding a plugin from stable will not work with neovim from unstable. I'll try to adapt it.
