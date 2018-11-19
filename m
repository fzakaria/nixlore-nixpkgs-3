From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Mon, 19 Nov 2018 04:02:32 +0000
Message-ID: <50634.rc234488701@nixpkgs.nixlore.dev>
In-Reply-To: <50634.rc234487224@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev> <50634.rc234487224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#discussion_r234488701
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -15,49 +12,47 @@
> [...]
>      export LC_ALL="en_US.UTF-8"
> -    ${python.interpreter} -m wormhole.test.run_trial wormhole
> +    substituteInPlace src/wormhole/test/test_cli.py \
> +      --replace 'getProcessOutputAndValue("locale", ["-a"])' 'getProcessOutputAndValue("locale", ["-a"], env=os.environ)' \
> +      --replace 'if (os.path.dirname(os.path.abspath(wormhole))' 'if not os.path.abspath(wormhole).startswith("/nix/store") and (os.path.dirname(os.path.abspath(wormhole))' \
> +      --replace 'locale_env = dict(LC_ALL=locale, LANG=locale)' 'locale_env = dict(LC_ALL=locale, LANG=locale, LOCALE_ARCHIVE=os.getenv("LOCALE_ARCHIVE"))'
> +
> +    rm -f src/wormhole/test/test_cli.py

I'm using sandboxing and it was good without this...
