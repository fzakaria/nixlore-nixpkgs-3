From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman: init at 1.0.0
Date: Thu, 06 Dec 2018 23:42:50 +0000
Message-ID: <51627.rc239655375@nixpkgs.nixlore.dev>
In-Reply-To: <51627.patch.b5eda4cccc2d@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev> <51627.patch.b5eda4cccc2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627#discussion_r239655375
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/conmon.nix b/pkgs/applications/virtualization/podman/conmon.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "07ar0dk9i072b14f6il51yqahxp5c4fkf5jzar8rxcpvymkdy8zq";
> +    inherit rev;
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    makeWrapper libtool gcc glib
> +  ];

Are you sure you need to specify all of these manually?  Normally they come in via `stdenv` by default.
