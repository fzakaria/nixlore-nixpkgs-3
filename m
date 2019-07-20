From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Sat, 20 Jul 2019 09:36:32 +0000
Message-ID: <64962.rc305574352@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305224672@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305224672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305574352
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -6,32 +6,22 @@
> [...]
> -  ];
> -
>    checkInputs = [
>      pytest
>      mock
> -#     Disable pytest_xdist tests for now, because our version seems to be too new.
> -#     pytest_xdist
> +    pytest_xdist

you may want to be careful with sed with -i, I believe only the GNU versions have it.
