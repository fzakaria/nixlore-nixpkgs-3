From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: prepare for python3 switch
Date: Wed, 07 Nov 2018 13:39:40 +0000
Message-ID: <49858.rc231506119@nixpkgs.nixlore.dev>
In-Reply-To: <49858.rc231496490@nixpkgs.nixlore.dev>
References: <49858@nixpkgs.nixlore.dev> <49858.rc231496490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49858#discussion_r231506119
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3720,7 +3720,9 @@ with pkgs;
>  
>    makebootfat = callPackage ../tools/misc/makebootfat { };
>  
> -  matrix-synapse = callPackage ../servers/matrix-synapse { };
> +  matrix-synapse = callPackage ../servers/matrix-synapse {
> +    python = python2;

Well, if the point is to allow switching to `python3` and it's almost there, doesn't it make sense to take `python`? Until the switch can be complete and we can take `python3` as an argument :)
