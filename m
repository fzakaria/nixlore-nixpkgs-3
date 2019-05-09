From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zmap: init at 2.1.1
Date: Thu, 09 May 2019 16:52:15 +0000
Message-ID: <61048.rc282573532@nixpkgs.nixlore.dev>
In-Reply-To: <61048.rc281845552@nixpkgs.nixlore.dev>
References: <61048@nixpkgs.nixlore.dev> <61048.rc281845552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61048#discussion_r282573532
X-GitHub-Login: Ma27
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

It seems as it still reads from `/etc/zmap/` by default, but it's changeable using `-C`.

> This is a common problem.


I know. This will work fine when installing the package in `environment.systemPackages`, but will cause problems if not I guess. What would you suggest here?
