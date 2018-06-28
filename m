From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 16:58:30 +0000
Message-ID: <39981.rc198914046@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.398dad270a0f@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.398dad270a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198914046
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -1,230 +1,231 @@
> [...]
> +      });
> +
> +      # python packages that appear unmaintained and were not accepted into the nixpkgs
> +      # tree because of that. These packages are only dependencies of the more-or-less
> +      # deprecated sagenb. However sagenb is still a default dependency and the doctests
> +      # depend on it.
> +      # See https://github.com/NixOS/nixpkgs/pull/38787 for a discussion.
> +      flask-oldsessions = python.pkgs.callPackage ./flask-oldsessions.nix {};

`self.callPackage` (or was it `super`, I thought we should use `self` in case of function references)
