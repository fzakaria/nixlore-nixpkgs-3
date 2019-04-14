From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.humanfriendly: init at 4.18
Date: Sun, 14 Apr 2019 16:44:56 +0000
Message-ID: <59466.rc275164947@nixpkgs.nixlore.dev>
In-Reply-To: <59466.rc275163730@nixpkgs.nixlore.dev>
References: <59466@nixpkgs.nixlore.dev> <59466.rc275163730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59466#discussion_r275164947
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanfriendly/default.nix b/pkgs/development/python-modules/humanfriendly/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # humanfriendly tests depends on coloredlogs which itself depends on
> +  # humanfriendly. This lead to infinite recursion when trying to
> +  # build this package so we have to disable the test suite :(
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Human friendly output for text interfaces using Python";
> +    homepage = https://pypi.org/project/humanfriendly/;

See 767ddae15df11f266b69412ee45ff398cce5d24f
