From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] humanize: remove platform restriction
Date: Wed, 07 Nov 2018 03:47:39 +0000
Message-ID: <49773.rc231373227@nixpkgs.nixlore.dev>
In-Reply-To: <49773.rc230652833@nixpkgs.nixlore.dev>
References: <49773@nixpkgs.nixlore.dev> <49773.rc230652833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49773#discussion_r231373227
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
> @@ -22,7 +22,6 @@ buildPythonPackage rec {
>      homepage = https://github.com/jmoiron/humanize;
>      license = licenses.mit;
>      maintainers = with maintainers; [ ];
> -    platforms = platforms.linux; # can only test on linux

I think it's safe to remove it since `humanize` only depends on python, and by default [`buildPythonPackage` uses python.meta.platforms](https://github.com/nixos/nixpkgs/blob/797e0d84a180dd24b7572ffef9a52677860970cb/pkgs/development/interpreters/python/mk-python-derivation.nix#L106)
