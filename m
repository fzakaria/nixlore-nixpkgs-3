From: "Meptl" <Meptl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.8.3 -> 0.8.12
Date: Wed, 03 Apr 2019 20:22:57 +0000
Message-ID: <58824.rc271916386@nixpkgs.nixlore.dev>
In-Reply-To: <58824.patch.a87ef4fa01db@nixpkgs.nixlore.dev>
References: <58824@nixpkgs.nixlore.dev> <58824.patch.a87ef4fa01db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58824#discussion_r271916386
X-GitHub-Login: Meptl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -2,31 +2,34 @@
> [...]
> +    sha256 = "1p8slx8nk15vyyzwc9ic50py0amk9p9nggp1973wfas0fxsg1r4f";
>    };
>  
>    LC_ALL = "en_US.UTF-8";
>    postPatch = ''
>      sed -ie "s|/bin/ls|${coreutils}/bin/ls|" tests/test_execer.py
> -    sed -ie 's|/usr/bin/env|${coreutils}/bin/env|' scripts/xon.sh
> +    sed -ie "s|SHELL=xonsh|SHELL=$out/bin/xonsh|" tests/test_integrations.py

I'm using $out/bin/xonsh because (if I understand correctly) for python projects the checkPhase == installCheckPhase, so we want to reference the "installed" binary.
