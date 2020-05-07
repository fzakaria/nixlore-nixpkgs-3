From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Thu, 07 May 2020 17:41:25 +0000
Message-ID: <85463.rc421679730@nixpkgs.nixlore.dev>
In-Reply-To: <85463.patch.ef122b653043@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.patch.ef122b653043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r421679730
X-GitHub-Login: timokau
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

Is it not possible to set these variables through environment variables or pass them to make somehow?
