From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 10:40:05 +0000
Message-ID: <43133.rc200809030@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200809030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/default.nix b/pkgs/development/libraries/gsignond/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace meson.build \
> +    --replace "sysconf_dir = '/etc'" "sysconf_dir = 'etc/'"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "a D-Bus service which performs user authentication on behalf of it's clients";
> +    homepage = https://gitlab.com/accounts-sso/gsignond;
> +    license = licenses.lgpl2;

This should be lgpl21Plus: https://gitlab.com/accounts-sso/gsignond/blob/44e1e3dca19ece7f35ed6ee8c9cfbd7767003dbb/src/daemon/main.c#L13
