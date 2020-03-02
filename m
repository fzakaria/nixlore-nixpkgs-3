From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd-confinement: Port to Python
Date: Mon, 02 Mar 2020 22:15:14 +0000
Message-ID: <80103.rc386683693@nixpkgs.nixlore.dev>
In-Reply-To: <80103.rc380801499@nixpkgs.nixlore.dev>
References: <80103@nixpkgs.nixlore.dev> <80103.rc380801499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80103#discussion_r386683693
X-GitHub-Login: flokli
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

I meant, let's just get rid of `__testSteps` alltogether, it doesn't do much.
