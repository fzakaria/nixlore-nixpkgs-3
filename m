From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.plv8: 2.3.11 -> 2.3.12
Date: Wed, 03 Jul 2019 03:48:22 +0000
Message-ID: <64227.rc299766741@nixpkgs.nixlore.dev>
In-Reply-To: <64227.patch.a94a497dbcef@nixpkgs.nixlore.dev>
References: <64227@nixpkgs.nixlore.dev> <64227.patch.a94a497dbcef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64227#discussion_r299766741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/plv8.nix b/pkgs/servers/sql/postgresql/ext/plv8.nix
> @@ -11,26 +11,26 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = ''
>      patchShebangs ./generate_upgrade.sh
>    '';
>  
> -  buildPhase = "make -f Makefile.shared all";
> -
>    installPhase = ''
>      mkdir -p $out/bin

should this be here? we don't put anything into it.

```
[nix-shell:~/.cache/nix-review/pr-64227]$ tree results/*
results/plv8
├── bin
├── lib
│   └── plv8-2.3.12.so
└── share
    └── postgresql
        └── extension
            ├── plcoffee--2.3.12.sql
            ├── plcoffee.control
            ├── plls--2.3.12.sql
            ├── plls.control
            ├── plv8--2.3.12.sql
            └── plv8.control

5 directories, 7 files
```
