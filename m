From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Tue, 12 Nov 2019 23:22:12 +0000
Message-ID: <73074.rc345498596@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r345498596
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-babelex/default.nix b/pkgs/development/python-modules/flask-babelex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    # Disabled 3 tests failing due to string representations of dates:
> +    # Like "12. April 2010 um 15:46:00 MESZ" != 12. "April 2010 15:46:00 MESZ"

sounds a bit like the time-related translations aren't applied properly, or have been updated since the tests were written. I couldn't find them in the `translations` subfolder. Did you check if airflow l10n in general works? If it supports it, at all :-D
