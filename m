From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:32:06 +0000
Message-ID: <50328.rc238784760@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.f0bd0fc0949c@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.f0bd0fc0949c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238784760
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-gfm/default.nix b/pkgs/development/python-modules/py-gfm/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.1.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "ef6750c579d26651cfd23968258b604228fd71b2a4e1f71dea3bea289e01377e";
> +  };
> +
> +  buildInputs = [ markdown ];

```suggestion
  propagatedBuildInputs = [ markdown ];
```
