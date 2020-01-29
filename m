From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodesPackages.insect: init at 5.4.0
Date: Wed, 29 Jan 2020 23:38:24 +0000
Message-ID: <70652.rc372690440@nixpkgs.nixlore.dev>
In-Reply-To: <70652.patch.c9d385ee327e@nixpkgs.nixlore.dev>
References: <70652@nixpkgs.nixlore.dev> <70652.patch.c9d385ee327e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70652#discussion_r372690440
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -35,6 +35,10 @@ nodePackages // {
>      name = "bitwarden-cli-${drv.version}";
>    });
>  
> +  insect = nodePackages.insect.override {
> +    nativeBuildInputs = [ pkgs.psc-package pkgs.purescript nodePackages.pulp ];

I'm not sure if node2nix sets up any default `nativeBuildInputs` but just in case this really should be

```nix
  insect = nodePackages.insect.override (drv: {
    nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.psc-package pkgs.purescript nodePackages.pulp ];
  });
```
