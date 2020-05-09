From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 07:31:50 +0000
Message-ID: <85463.rc422464210@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc422463843@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc422463843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422464210
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/bytestructures/default.nix b/pkgs/development/guile-modules/bytestructures/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "TaylanUB";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0q0habjiy3h9cigb7q1br9kz6z212dn2ab31f6dgd3rrmsfn5rvb";
> +  };
> +
> +  postConfigure = ''
> +    sed -i '/moddir\s*=/s%=.*%=''${out}/share/guile/site%' Makefile;

Yes, like I said to timo above, it's not something that can be substituted by autotools, it's hardcoded in the Makefile.
