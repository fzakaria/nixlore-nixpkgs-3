From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 02:54:04 +0000
Message-ID: <84004.rc402023445@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402023445
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/${pname}/${pname}/-/archive/v${version}/${pname}-v${version}.tar.gz";
> +    sha256 = "01aagv6dam37fvp5nsp9s7dr5ckpn0k4397y0yz60zl1ri3wfbz1";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook libtool pkgconfig texinfo ];

canonical name > alias
```suggestion
  nativeBuildInputs = [ autoreconfHook libtool pkg-config texinfo ];
```
