From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 07:27:44 +0000
Message-ID: <85463.rc422463843@nixpkgs.nixlore.dev>
In-Reply-To: <85463.patch.d58fd99ca2ca@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.patch.d58fd99ca2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422463843
X-GitHub-Login: doronbehar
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

Did you try something like this:

https://github.com/NixOS/nixpkgs/blob/fa0849d02308ea4d0b646f6fffff07cd042ab810/pkgs/development/guile-modules/guile-ncurses/default.nix#L17-L19

Or perhaps even better:

```nix
configureFlags = [
  "--with-guilesitedir=${placeholder "out"}/share/guile/site"
];
