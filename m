From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appdaemon: 3.0.5 -> 4.0.1
Date: Thu, 30 Jan 2020 13:23:42 +0000
Message-ID: <78734.rc372943796@nixpkgs.nixlore.dev>
In-Reply-To: <78734.patch.b23b1e3d7ccc@nixpkgs.nixlore.dev>
References: <78734@nixpkgs.nixlore.dev> <78734.patch.b23b1e3d7ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78734#discussion_r372943796
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pytest
> +    numpy
> +  ];
> +
> +  # skipped tests require murmur module
> +  checkPhase = ''
> +    py.test -k "not test_prep_str_murmur3_64bit and not test_prep_str_murmur3_128bit" tests
> +  '';

We have `pytestCheckHook` that will process `disabledTests`.
