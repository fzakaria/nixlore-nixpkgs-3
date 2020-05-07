From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Thu, 07 May 2020 17:45:22 +0000
Message-ID: <85463.rc421682124@nixpkgs.nixlore.dev>
In-Reply-To: <85463.patch.53da894468ee@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.patch.53da894468ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r421682124
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "0q0habjiy3h9cigb7q1br9kz6z212dn2ab31f6dgd3rrmsfn5rvb";
> +    };
> +
> +    postConfigure = ''
> +      sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;
> +      sed -i '/godir\s*=/s%=.*%=''${out}/share/guile/ccache%' Makefile;

Same comment from before applies here. If we need to do this multiple times, that's even more reason to find a better way.
