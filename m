From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Wed, 12 Apr 2017 00:54:24 +0000
Message-ID: <24772.rc111046304@nixpkgs.nixlore.dev>
In-Reply-To: <24772.rc110924613@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev> <24772.rc110924613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#discussion_r111046304
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25,9 +25,18 @@ with pkgs;
> [...]
> +    else
> +      self;
> +
> +  callPackage-i686 = pkgs-i686.callPackage;
> +
> +  # DEPRECATED
> +  pkgsi686Linux = pkgs-i686;
> +  callPackage_i686 = callPackage-i686;

The nixpkgs release notes haven't been touched in a few years.  Do you mean the nixos release notes for 17.09?
