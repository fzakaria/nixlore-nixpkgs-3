From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Wed, 23 Oct 2019 15:19:39 +0000
Message-ID: <71797.rc338114621@nixpkgs.nixlore.dev>
In-Reply-To: <71797.rc337975288@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev> <71797.rc337975288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#discussion_r338114621
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -0,0 +1,149 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +  checkInputs = with py.pkgs; [ pytest mock ];
> +  checkPhase = ''
> +    cd azure
> +    pytest
> +    python -m azure.cli --help

this was just to find which  which packages still had python2 style `__init__.py's`, as they would be missing setuputools, i eventually plan to remove
