From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 4.16.2018.08.03 -> 4.18.2018.08.31
Date: Thu, 30 Aug 2018 21:56:42 +0000
Message-ID: <45774.rc214193470@nixpkgs.nixlore.dev>
In-Reply-To: <45774.patch.3d1fecd5bd92@nixpkgs.nixlore.dev>
References: <45774@nixpkgs.nixlore.dev> <45774.patch.3d1fecd5bd92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45774#discussion_r214193470
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bcachefs.nix b/nixos/tests/bcachefs.nix
> @@ -0,0 +1,53 @@
> [...]
> +          "udevadm settle"
> +        );
> +      '' + extraTest;
> +
> +        meta.maintainers = [ pkgs.stdenv.lib.maintainers.chiiruno ];
> +    };
> +in {
> +  stable = makeBcachefsTest "stable" { };

if the test is supposed to be run by hydra, it should be also referenced in `nixpkgs/nixos/release.nix`
