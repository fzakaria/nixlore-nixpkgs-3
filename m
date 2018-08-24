From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Fri, 24 Aug 2018 07:51:34 +0000
Message-ID: <45497.rc212547552@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212547552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pex/default.nix b/pkgs/development/tools/pex/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    prePatch = ''
> +      substituteInPlace setup.py --replace 'SETUPTOOLS_REQUIREMENT,' '"setuptools",'
> +      substituteInPlace setup.py --replace 'WHEEL_REQUIREMENT,' '"wheel",'
> +    '';
> +    patches = [ ./set-source-date-epoch.patch ];
> +
> +    # A few more dependencies I don't want to handle right now...
> +    doCheck = false;

Did you check whether these dependencies have been packaged in the meantime?
