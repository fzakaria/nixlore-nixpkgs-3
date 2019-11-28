From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: fix a segfault when changing profile picture
Date: Thu, 28 Nov 2019 14:33:21 +0000
Message-ID: <74472.rc351811320@nixpkgs.nixlore.dev>
In-Reply-To: <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
References: <74472@nixpkgs.nixlore.dev> <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74472#discussion_r351811320
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -13,19 +8,17 @@ let
> [...]
> -  throwSystem = throw "Unsupported system: ${system}";
> -
>    pname = "wire-desktop";
>  
>    version = {
>      x86_64-linux = "3.11.2912";
>      x86_64-darwin = "3.10.3215";
> -  }.${system} or throwSystem;

We actually needed this. See https://github.com/NixOS/nixpkgs/pull/65917
