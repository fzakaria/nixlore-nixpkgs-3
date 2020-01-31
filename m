From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodesPackages.insect: init at 5.4.0
Date: Fri, 31 Jan 2020 05:52:57 +0000
Message-ID: <70652.rc373325358@nixpkgs.nixlore.dev>
In-Reply-To: <70652.rc372690440@nixpkgs.nixlore.dev>
References: <70652@nixpkgs.nixlore.dev> <70652.rc372690440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70652#discussion_r373325358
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

Ok, but we don't want to step on its toes if `buildNodePackage` is ever updated in the future to start using `nativeBuildInputs`.
