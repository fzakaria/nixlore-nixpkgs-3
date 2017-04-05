From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.4 -> 0.9.5
Date: Wed, 05 Apr 2017 12:57:31 +0000
Message-ID: <24131.rc109907614@nixpkgs.nixlore.dev>
In-Reply-To: <24131.patch.4ac06ea6a13b@nixpkgs.nixlore.dev>
References: <24131@nixpkgs.nixlore.dev> <24131.patch.4ac06ea6a13b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24131#discussion_r109907614
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildbot.nix b/nixos/tests/buildbot.nix
> @@ -4,43 +4,108 @@ import ./make-test.nix ({ pkgs, ... } : {
> [...]
> +      systemctl -l --no-pager status buildbot-worker && \
> +      systemctl stop buildbot-worker && \
> +      ls -la /home/bbworker/worker \
> +    "));
> +
> +
> +    # Test buildbot daemon mode
> +    # NOTE: daemon mode tests disabled due to broken PYTHONPATH child inheritence

Buildbot standalone daemon mode broken as of 49b20e5 and ca5a1d9 due to broken PYTHONPATH in `runCommand` `makeWrapper`.  Tests disabled.
