From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Tue, 07 May 2019 21:58:51 +0000
Message-ID: <61048.rc281845552@nixpkgs.nixlore.dev>
In-Reply-To: <61048.patch.ecafe8a7afe8@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev> <61048.patch.ecafe8a7afe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r281845552
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zmap/default.nix b/pkgs/tools/security/zmap/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0yaahaiawkjk020hvsb8pndbrk8k10wxkfba1irp12a4sj6rywcs";
> +  };
> +
> +  patches = [ ./0001-The-byacc-binary-in-nixpkgs.byacc-is-named-yacc.patch ];
> +
> +  cmakeFlags = [ "-DRESPECT_INSTALL_PREFIX_CONFIG=ON" ];

So this will install the config within our prefix. Will it still read it at `/etc`? This is a common problem.
