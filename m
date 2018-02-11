From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 13:13:16 +0000
Message-ID: <34835.rc167434534@nixpkgs.nixlore.dev>
In-Reply-To: <34835.patch.eb3611a8f33a@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev> <34835.patch.eb3611a8f33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#discussion_r167434534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.4.0";
> +
> +  src = fetchurl {
> +    url = "${meta.homepage}/archive/v${version}.tar.gz";
> +    sha256 = "06x1zc9qizmcg4lxlh2w5amcq7igqlrs1kkvvi1czb5wy689ygsi";
> +  };
> +
> +  nativeBuildInputs = [ xorgserver pytest i3 ];

This is probably better suited for `checkInputs`.
