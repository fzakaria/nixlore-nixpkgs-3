From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 07:40:54 +0000
Message-ID: <85463.rc422465014@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc422463843@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc422463843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422465014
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

And what's wrong with this output:

```
$ tree $(nix-build -A guile-json)
result
├── lib
│   └── guile
│       └── 2.2
│           └── site-ccache
│               ├── json
│               │   ├── builder.go
│               │   └── parser.go
│               └── json.go
└── share
    └── guile
        └── site
            └── 2.2
                ├── json
                │   ├── builder.scm
                │   └── parser.scm
                └── json.scm

10 directories, 6 files
```
