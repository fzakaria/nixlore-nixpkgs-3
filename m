From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] corosync: 2.4.1 -> 2.4.2
Date: Mon, 05 Dec 2016 15:26:47 +0000
Message-ID: <20916.rc90886389@nixpkgs.nixlore.dev>
In-Reply-To: <20916.rc90846303@nixpkgs.nixlore.dev>
References: <20916@nixpkgs.nixlore.dev> <20916.rc90846303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20916#discussion_r90886389
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librdmacm/default.nix b/pkgs/development/libraries/librdmacm/default.nix
> @@ -10,6 +11,22 @@ stdenv.mkDerivation rec {
> [...]
> +    includedir=\''${prefix}/include
> +
> +    Name: RDMA library
> +    Version: ${version}
> +    Description: Library for managing RDMA connections
> +    Libs: -L\''${libdir} -lrdmacm
> +    Cflags: -I\''${includedir}
> +    EOF

No, i didn't try but you are right it would be better to have this in upstream sources. I will try to submit pull requests to the related projects when I will have time.
