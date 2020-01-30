From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodesPackages.insect: init at 5.4.0
Date: Thu, 30 Jan 2020 19:08:06 +0000
Message-ID: <70652.rc373137941@nixpkgs.nixlore.dev>
In-Reply-To: <70652.rc372690440@nixpkgs.nixlore.dev>
References: <70652@nixpkgs.nixlore.dev> <70652.rc372690440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70652#discussion_r373137941
X-GitHub-Login: teto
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

seems like it doesnt https://github.com/teto/nixpkgs/blob/dece5e6d0bd5556018ee1faf19bf94f3e1672849/pkgs/development/node-packages/node-env.nix#L376
