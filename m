From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 10:36:07 +0000
Message-ID: <43133.rc200808933@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200808933
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/default.nix b/pkgs/development/libraries/gsignond/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  mesonFlags = [
> +    # Building documentation does not work in sandboxed environments
> +    "-D documentation=false"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +    --replace "sysconf_dir = '/etc'" "sysconf_dir = 'etc/'"

I think this will not work, since the path is used in the code to find the configuration (`GSIGNOND_SYSCONF_DIR`). You need to patch just [this line](https://gitlab.com/accounts-sso/gsignond/blob/44e1e3dca19ece7f35ed6ee8c9cfbd7767003dbb/meson.build#L98). Also patch files are better than `sed`ing, since it makes sure the replacement still works.
