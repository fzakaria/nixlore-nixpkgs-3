From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: Emacs 27 derivation
Date: Wed, 24 Jul 2019 00:37:44 +0000
Message-ID: <65300.rc306587705@nixpkgs.nixlore.dev>
In-Reply-To: <65300.rc306578816@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev> <65300.rc306578816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300#discussion_r306587705
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17585,6 +17585,18 @@ in
> [...]
>  
> +  emacsHead = callPackage ../applications/editors/emacs/head.nix {
> +    # use override to enable additional features
> +    libXaw = xorg.libXaw;
> +    Xaw3d = null;
> +    gconf = null;
> +    alsaLib = null;
> +    imagemagick = null;

in emacs 27 it's disabled by default, recent replaced by something else. I haven't actualy c hanged these options from what emacs26 called default.nix with anyways
