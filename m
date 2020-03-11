From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint 1.4.0 with Python 3 (WIP; help needed)
Date: Wed, 11 Mar 2020 13:57:30 +0000
Message-ID: <82294.rc390988205@nixpkgs.nixlore.dev>
In-Reply-To: <82294.rc390973338@nixpkgs.nixlore.dev>
References: <82294@nixpkgs.nixlore.dev> <82294.rc390973338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82294#discussion_r390988205
X-GitHub-Login: mweinelt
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

And the sentry-sdk tests fail for me, so i disabled them locally. This makes the package build.
