From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.llfuse: darwin support, use in borgbackup
Date: Fri, 24 Jan 2020 22:43:24 +0000
Message-ID: <78429.rc370874538@nixpkgs.nixlore.dev>
In-Reply-To: <78429.patch.6d46f05945a2@nixpkgs.nixlore.dev>
References: <78429@nixpkgs.nixlore.dev> <78429.patch.6d46f05945a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78429#discussion_r370874538
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -11,9 +11,22 @@ buildPythonPackage rec {
> [...]
> +    # against. Due to an implementation bug in the tests, actually
> +    # errors while loading the test suite.
> +    ./assume-no-osxfuse.patch
> +
> +    # Tests features that require /proc
> +    ./skip-test_sup_groups-darwin.patch
> +  ];
> +

Are these bugs upstream? We usally try to only ship NixOS-specific patches in nixpkgs, and `fetchpatch` patches from PRs instead…
