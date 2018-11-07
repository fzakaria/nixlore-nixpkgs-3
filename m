From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: prepare for python3 switch
Date: Wed, 07 Nov 2018 14:41:33 +0000
Message-ID: <49858.rc231531037@nixpkgs.nixlore.dev>
In-Reply-To: <49858.rc231496490@nixpkgs.nixlore.dev>
References: <49858@nixpkgs.nixlore.dev> <49858.rc231496490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49858#discussion_r231531037
X-GitHub-Login: dotlambda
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

Alright, why not.
