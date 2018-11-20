From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Tue, 20 Nov 2018 17:11:50 +0000
Message-ID: <50634.rc235092545@nixpkgs.nixlore.dev>
In-Reply-To: <50634.rc234885874@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev> <50634.rc234885874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#discussion_r235092545
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -14,49 +12,40 @@
> [...]
>      sed -i -e "s|'ifconfig'|'${nettools}/bin/ifconfig'|" src/wormhole/ipaddrs.py
> -    sed -i -e "s|if (os.path.dirname(os.path.abspath(wormhole))|if not os.path.abspath(wormhole).startswith('/nix/store') and (os.path.dirname(os.path.abspath(wormhole))|" src/wormhole/test/test_cli.py
> -
> -    # magic-wormhole will attempt to find all available locales by running
> -    # 'locale -a'.  If we're building on Linux, then this may result in us
> -    # running the system's locale binary instead of the one from Nix, so let's
> -    # ensure we patch this.
> -    sed -i -e 's|getProcessOutputAndValue("locale"|getProcessOutputAndValue("${glibc}/bin/locale"|' src/wormhole/test/test_cli.py

not anymore we pass `glibcLocales` as buildInput and patch to `getProcessOutputAndValue` os.environ to honor it. I've checked that the tests affected are executed correctly
