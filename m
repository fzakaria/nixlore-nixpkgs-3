From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 13 Oct 2016 11:07:07 +0000
Message-ID: <19508.rc83192094@nixpkgs.nixlore.dev>
In-Reply-To: <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev> <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#discussion_r83192094
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30195,4 +30233,162 @@ in modules // {
> [...]
> +      # typing is part of stdlib in python 3.5+
> +      sed -i '/typing/d' setup.py
> +      # allow patch level updates to voluptuous
> +      sed -i -r "s/(voluptuous)==(.*)'/\1>=\2,<1'/" setup.py
> +    '';
> +
> +    checkPhase = ''
> +      PYTHONPATH=$PYTHONPATH:'.:tests' py.test

typically running `py.test` is sufficient. Occasionally it helps to specify the folder with tests `py.test folder/with/tests` or `py.test $out`. Otherwise, this is fine.
