From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocaml-sqlite3: 2.0.9 -> 5.0.1
Date: Thu, 09 Jan 2020 12:16:47 +0000
Message-ID: <77295.rc364708312@nixpkgs.nixlore.dev>
In-Reply-To: <77295.patch.a1ee5cf70898@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev> <77295.patch.a1ee5cf70898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295#discussion_r364708312
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sqlite3/default.nix b/pkgs/development/ocaml-modules/sqlite3/default.nix
> @@ -1,18 +1,16 @@
> [...]
> +    sha256 = "0iymkszrs6qwak0vadfzc8yd8jfwn06zl08ggb4jr2mgk2c8mmsn";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ ocaml findlib ocamlbuild sqlite ];
> -
> -  createFindlibDestdir = true;
> +  buildInputs = [ dune-configurator ocaml sqlite ];

```suggestion
  buildInputs = [ sqlite ];
```
