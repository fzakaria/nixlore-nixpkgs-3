From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 29 May 2020 02:50:43 +0000
Message-ID: <87828.rc432228197@nixpkgs.nixlore.dev>
In-Reply-To: <87828.patch.02e72108cf49@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev> <87828.patch.02e72108cf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#discussion_r432228197
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rethinkdb/default.nix b/pkgs/development/python-modules/rethinkdb/default.nix
> @@ -1,23 +1,26 @@
> [...]
>      inherit pname version;
> -    sha256 = "e1c1f8ad93bc1c6f2aaa73afc333c57d505d8cc08c437d78a5c1eb8dc4b7e8c2";
> +    sha256 = "0x4xg2252k612g9i4n64rimvjy2znc78gmq73v8gbwwa94mjbd2f";
>    };
>  
>    doCheck = false;
>  
> +  buildInputs = with python2.pkgs; [ six ];

in python-modules, the python packages are parameterized per python interpreter, don't bring in interpreter, rather individual packages
```suggestion
  buildInputs = [ six ];
```
