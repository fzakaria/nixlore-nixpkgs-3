From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial: treewide: random noop cleanups
Date: Wed, 05 Sep 2018 18:39:46 +0000
Message-ID: <46076.rc215382775@nixpkgs.nixlore.dev>
In-Reply-To: <46076.patch.409270826112@nixpkgs.nixlore.dev>
References: <46076@nixpkgs.nixlore.dev> <46076.patch.409270826112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46076#discussion_r215382775
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16022,7 +16022,7 @@ with pkgs;
>        ImageCaptureCore GSS ImageIO;
>    };
>  
> -  emacsPackagesGen = emacs: self: let callPackage = newScope self; in rec {
> +  emacsPackagesFor = emacs: self: let callPackage = newScope self; in rec {

Does this need an alias.nix entry? Not sure whether this was intended to be user-exposed.
