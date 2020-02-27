From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd-confinement: Port to Python
Date: Thu, 27 Feb 2020 15:59:21 +0000
Message-ID: <80103.rc385202209@nixpkgs.nixlore.dev>
In-Reply-To: <80103.rc380801499@nixpkgs.nixlore.dev>
References: <80103@nixpkgs.nixlore.dev> <80103.rc380801499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80103#discussion_r385202209
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -34,52 +34,53 @@ import ./make-test.nix {
> [...]
>  
> -      __testSteps = lib.mkOrder num ''
> -        subtest '${lib.escape ["\\" "'"] description}', sub {
> -          $machine->succeed('echo ${toString num} > /teststep');
> -          ${testScript}
> -        };
> -      '';
> +      __testSteps = lib.mkOrder num (''

done
