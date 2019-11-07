From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the missing pyjson5 module
Date: Thu, 07 Nov 2019 16:46:43 +0000
Message-ID: <72974.rc343757213@nixpkgs.nixlore.dev>
In-Reply-To: <72974.patch.5c56c3b07181@nixpkgs.nixlore.dev>
References: <72974@nixpkgs.nixlore.dev> <72974.patch.5c56c3b07181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72974#discussion_r343757213
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjson5/default.nix b/pkgs/development/python-modules/pyjson5/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0nyngj18jlkgvm1177lc3cj47wm4yh3dqigygvcvw7xkyryafsqn";
> +  };
> +
> +  doCheck = false;
> +
> +  configurePhase = ''

Please don't remove the default configure phase. This is not necessary with `buildPythonPackage`.
