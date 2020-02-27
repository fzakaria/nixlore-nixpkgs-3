From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSMPythonTools: init at 0.2.6
Date: Thu, 27 Feb 2020 17:10:55 +0000
Message-ID: <80444.rc385248831@nixpkgs.nixlore.dev>
In-Reply-To: <80444.rc381677258@nixpkgs.nixlore.dev>
References: <80444@nixpkgs.nixlore.dev> <80444.rc381677258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80444#discussion_r385248831
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osmpythontools/default.nix b/pkgs/development/python-modules/osmpythontools/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    matplotlib
> +    numpy
> +    pandas
> +    ujson
> +    xarray
> +  ];
> +
> +  patches = [ ./remove-unused-dependency.patch ];

How should we proceed here?

- Should `doCheck = false;` be included or not?
- Should we wait for #80595 (cd97c055a09c076de0cecf28f683d43d4da35d20 or b25621adf20d5c96a47f13f3df520bf6693bfff4) to hit `master` and then rebase #80444's branch on that?
  - if so, how and when will #80595 get into `master`?
