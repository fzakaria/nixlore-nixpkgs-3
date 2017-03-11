From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renderdoc: init at version 0.34pre
Date: Sat, 11 Mar 2017 23:42:37 +0000
Message-ID: <23769.rc105545043@nixpkgs.nixlore.dev>
In-Reply-To: <23769.patch.17a6c1bc14b2@nixpkgs.nixlore.dev>
References: <23769@nixpkgs.nixlore.dev> <23769.patch.17a6c1bc14b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23769#discussion_r105545043
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "baldurk";
> +    repo = "renderdoc";
> +
> +    rev = "5e2717daec53e5b51517d3231fb6120bebbe6b7a";
> +    sha256 = "1zpvjvsj5c441kyjpmd2d2r0ykb190rbq474nkmp1jk72cggnpq0";
> +  };
> +
> +  buildInputs = [ cmake qtbase git pkgconfig xorg.libpthreadstubs xorg.libXdmcp qtx11extras ];

cmake, pkgconfig would go into nativeBuildInputs. Git should not be specified as a dependency
