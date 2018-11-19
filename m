From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Mon, 19 Nov 2018 04:03:19 +0000
Message-ID: <50634.rc234488860@nixpkgs.nixlore.dev>
In-Reply-To: <50634.patch.a92b26c11f90@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev> <50634.patch.a92b26c11f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#discussion_r234488860
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -15,49 +12,47 @@
> [...]
> -  checkPhase = ''
> -    export PATH="$PATH:$out/bin"
> +  preCheck = ''
> +    export PATH=$out/bin:$PATH
>      export LANG="en_US.UTF-8"
>      export LC_ALL="en_US.UTF-8"
> -    ${python.interpreter} -m wormhole.test.run_trial wormhole
> +    substituteInPlace src/wormhole/test/test_cli.py \

This test had to have been fine if we're correcting it.
