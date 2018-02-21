From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Python language server provider
Date: Wed, 21 Feb 2018 03:06:37 +0000
Message-ID: <31180.rc169525363@nixpkgs.nixlore.dev>
In-Reply-To: <31180.rc169393123@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev> <31180.rc169393123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180#discussion_r169525363
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/python-language-server/default.nix b/pkgs/servers/python-language-server/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0.15.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1al97fc27fjnd7h6wvx0kk0lr3iygbqwmb1fsx81252sqgw1knxl";
> +  };
> +
> +  postPatch = stdenv.lib.optionalString (!pythonOlder "3.0") ''

LanguageServerProtocol says "A Python 2.7 and 3.4+ implementation of the Language Server Protocol."  so some people might want to use it with python2. So even if it is  an application. maybe I should implement it as a python-module ?
