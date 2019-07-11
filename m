From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Thu, 11 Jul 2019 16:33:59 +0000
Message-ID: <64462.rc302638512@nixpkgs.nixlore.dev>
In-Reply-To: <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.patch.7141b6c4b092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r302638512
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
> @@ -16,13 +17,18 @@ buildPythonPackage rec {
>      sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
>    };
>  
> -  buildInputs = [ pytest unittest2 ];
> +  patches = [ ./0001-graphviz_path.patch ];

```suggestion
  patches = [ 
    (substituteAll {
      src = ./0001-graphviz_path.patch;
      graphviz = "${pkgs.graphviz}/bin";
    })
  ];
```

This is an improved way to do the patching, it will eliminate the step in `postPatch`.
