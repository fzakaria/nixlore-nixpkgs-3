From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 06:37:36 +0000
Message-ID: <85463.rc422459809@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc421679730@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc421679730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422459809
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchurl {
> +    url = "https://notabug.org/cwebber/${pname}/archive/v${version}.tar.gz";
> +    sha256 = "1qj1yw0kman984x584jjjxnjdhm0pwgp09iyn3b5rqajx7svpqcd";
> +  };
> +
> +  postConfigure = ''
> +    sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;
> +    sed -i '/godir\s*=/s%=.*%=''${out}/share/guile/ccache%' Makefile;

No (or I would have done :p)

I know this is flimsy, but it's also a very short Makefile so there's little room for error here.
