From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Tue, 20 Nov 2018 05:30:49 +0000
Message-ID: <50634.rc234873208@nixpkgs.nixlore.dev>
In-Reply-To: <50634.rc234487224@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev> <50634.rc234487224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#discussion_r234873208
X-GitHub-Login: marsam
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

sorry for the delay, building it with `nix-build -I . -A pythonPackages.magic-wormhole --option sandbox true` gives me the following errors  https://gist.github.com/c9d700fb7ac00e4ab303adee1c497921
fwiw right now I'm building it on darwin and linux (remote-builder)
