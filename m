From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: init at 10.8.0
Date: Mon, 08 Jul 2019 22:45:52 +0000
Message-ID: <64109.rc301330861@nixpkgs.nixlore.dev>
In-Reply-To: <64109.patch.f658a3c80754@nixpkgs.nixlore.dev>
References: <64109@nixpkgs.nixlore.dev> <64109.patch.f658a3c80754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64109#discussion_r301330861
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  version = "10.8.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/jgraph/drawio-desktop/releases/download/v${version}/draw.io-x86_64-${version}.rpm";
> +    sha256 = "0c5wymzhbp72x0yhvw7vb4akkdvj97npl9kglk79vqjbzfn5di9k";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook rpmextract wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ 
    autoPatchelfHook
    rpmextract
    wrapGAppsHook
  ];
```
