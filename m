From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] humanize: remove platform restriction
Date: Mon, 05 Nov 2018 07:33:12 +0000
Message-ID: <49773.rc230652833@nixpkgs.nixlore.dev>
In-Reply-To: <49773.patch.91c9d5a00ae7@nixpkgs.nixlore.dev>
References: <49773@nixpkgs.nixlore.dev> <49773.patch.91c9d5a00ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49773#discussion_r230652833
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
> @@ -22,7 +22,6 @@ buildPythonPackage rec {
>      homepage = https://github.com/jmoiron/humanize;
>      license = licenses.mit;
>      maintainers = with maintainers; [ ];
> -    platforms = platforms.linux; # can only test on linux

I think you want to put `platforms.unix` here, not remove the `platforms` specification.
