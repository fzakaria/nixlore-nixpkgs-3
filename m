From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint 1.4.0 with Python 3 (WIP; help needed)
Date: Wed, 11 Mar 2020 18:24:47 +0000
Message-ID: <82294.rc391176307@nixpkgs.nixlore.dev>
In-Reply-To: <82294.rc390973338@nixpkgs.nixlore.dev>
References: <82294@nixpkgs.nixlore.dev> <82294.rc390973338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82294#discussion_r391176307
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -33,70 +41,37 @@ let
> [...]
> -        ''-e 's@${e}[<>=]+.*@${e}",@g' \''
> -      ) ignoreVersionConstraints)}
> -      setup.py
> -  '';
> -
>    checkPhase = ''
> -    HOME=$(mktemp -d) nosetests ${lib.optionalString stdenv.isDarwin "--exclude=test_set_external_modification"}
> +    HOME=$(mktemp -d) nosetests --exclude-test=util.test_pip.test_check_setup ${lib.optionalString stdenv.isDarwin "--exclude=test_set_external_modification"}

I'm getting the same result as @mweinelt. @WhittlesJr Do you have sandboxing disabled by any chance?
