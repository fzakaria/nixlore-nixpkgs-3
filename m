From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 13:46:10 +0000
Message-ID: <35175.rc169079483@nixpkgs.nixlore.dev>
In-Reply-To: <35175.rc169069213@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev> <35175.rc169069213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#discussion_r169079483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -22,30 +21,25 @@
> [...]
> -  buildInputs = [ nettools glibcLocales ];
> +  buildInputs = [ nettools ];
>    propagatedBuildInputs = [ autobahn cffi click hkdf pynacl spake2 tqdm ipaddress humanize pyopenssl service-identity txtorcon ];
>  
>    postPatch = ''
>      sed -i -e "s|'ifconfig'|'${nettools}/bin/ifconfig'|" src/wormhole/ipaddrs.py
>      sed -i -e "s|if (os.path.dirname(os.path.abspath(wormhole))|if not os.path.abspath(wormhole).startswith('/nix/store') and (os.path.dirname(os.path.abspath(wormhole))|" src/wormhole/test/test_cli.py
> -  '' + lib.optionalString (pythonAtLeast "3.3") ''

Because of https://github.com/warner/magic-wormhole/commit/13b1539409b0afc1e63ad292322d64bd18e35eb0, which happened after the 0.10.5 release as I see right now.
I can however revert that change if you want.
