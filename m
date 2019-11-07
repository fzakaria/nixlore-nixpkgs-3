From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Thu, 07 Nov 2019 21:24:29 +0000
Message-ID: <71797.rc343881889@nixpkgs.nixlore.dev>
In-Reply-To: <71797.rc337975288@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev> <71797.rc337975288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#discussion_r343881889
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

removed, now that the namespacing issues are done
