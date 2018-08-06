From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix_receiver: allow custom certs and hooks for the installation
Date: Mon, 06 Aug 2018 10:14:36 +0000
Message-ID: <44522.rc207840017@nixpkgs.nixlore.dev>
In-Reply-To: <44522.patch.3d7b147a2c63@nixpkgs.nixlore.dev>
References: <44522@nixpkgs.nixlore.dev> <44522.patch.3d7b147a2c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44522#discussion_r207840017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-receiver/default.nix b/pkgs/applications/networking/remote/citrix-receiver/default.nix
> @@ -156,7 +156,7 @@ let
>          '';
>        };
>  
> -      phases = [ "unpackPhase" "installPhase" ];
> +      phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

`dontBuild = true;` seems more economical here.
