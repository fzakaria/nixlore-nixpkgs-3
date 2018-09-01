From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 10:49:09 +0000
Message-ID: <45890.rc214510533@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510533
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildbot.nix b/nixos/tests/buildbot.nix
> @@ -1,111 +1,117 @@
> [...]
> +    '';
> +
> +    meta.maintainers = with pkgs.stdenv.lib.maintainers; [ nand0p ];
> +
> +  };
> +in {
> +  python2 = mkBuildbotTest pkgs.python2;
> +  python3 = mkBuildbotTest pkgs.python3;

Very nice!
