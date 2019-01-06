From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 01:57:20 +0000
Message-ID: <53472.rc245493779@nixpkgs.nixlore.dev>
In-Reply-To: <53472.patch.712f5f9dafe1@nixpkgs.nixlore.dev>
References: <53472@nixpkgs.nixlore.dev> <53472.patch.712f5f9dafe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472#discussion_r245493779
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19814,6 +19814,8 @@ in
>  
>    virtinst = callPackage ../applications/virtualization/virtinst {};
>  
> +  virtscreen = callPackage ../tools/admin/virtscreen {};

I think this application has to be `python3` so you might as well do `python3Packages.callPackage`

This does https://github.com/NixOS/nixpkgs/blob/9d8ccfe00f1c3b6122fa53529abbe2be381fccea/pkgs/top-level/python-packages.nix#L32

Basically everything that is in scope for derivations at  pkgs/development/python-modules will be for virtscreen.
