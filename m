From: "melsigl" <melsigl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 19:48:09 +0000
Message-ID: <71248.rc336194024@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335748613@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335748613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r336194024
X-GitHub-Login: melsigl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    nbconvert
> +    pytest-pylint
> +    numba
> +    pandas
> +    matplotlib
> +  ];
> +
> +  # specify unpackPhase here to fix error when trying to unpack wheel file

Maybe I am missing something here. I thought so as well that I don't need to explicitly specify the `unpackPhase` when specifying `format = "wheel";.` However, I encountered the following error when building:
`do not know how to unpack source archive /nix/store/811wrrzyr3330b36zkpf42z44q9xpngr-phik-0.9.8-py3-none-any.whl`
And then building failed with exit code 1.
