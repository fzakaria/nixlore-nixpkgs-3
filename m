From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Mon, 13 Apr 2020 12:54:13 +0000
Message-ID: <69637.rc407463995@nixpkgs.nixlore.dev>
In-Reply-To: <69637.rc334018957@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.rc334018957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r407463995
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1x1yp63lg3jxpg9igw8lh5rc51q353ifsa1bailb4qb51r54kh0d";
> +  };
> +
> +  # no python3 support yet
> +  doCheck = false;

it requires additionnal pdfs https://github.com/pmaupin/pdfrw#6testing . I think it's fine to disable them. The decision can be revisited when and if the package breaks.
