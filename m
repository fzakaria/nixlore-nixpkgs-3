From: "remche" <remche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Yade: init at 2017.01a
Date: Mon, 19 Jun 2017 10:30:39 +0000
Message-ID: <26651.rc122672284@nixpkgs.nixlore.dev>
In-Reply-To: <26651.patch.09fbc3574391@nixpkgs.nixlore.dev>
References: <26651@nixpkgs.nixlore.dev> <26651.patch.09fbc3574391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26651#discussion_r122672284
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    };
> +
> +    nativeBuildInputs = [
> +      pkgconfig
> +      cmake
> +      makeWrapper
> +      python2Packages.wrapPython
> +      gmp.dev

No, had to add the .dev, cmake was not finding it.
