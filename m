From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Wed, 13 Feb 2019 20:53:00 +0000
Message-ID: <55723.rc256584374@nixpkgs.nixlore.dev>
In-Reply-To: <55723.patch.5a00711ef849@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev> <55723.patch.5a00711ef849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#discussion_r256584374
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/x11docker/default.nix b/pkgs/applications/virtualization/x11docker/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "x11docker";
> +    rev = "v${version}";
> +    sha256 = "0fcdr8i3crf4cina41h030q2jf5zvafll97iff129dl3sb27jnvi";
> +  };
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ nx-libs xorg.xhost xorg.xinit ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];

prefer `dontBuild = true;` because it will enable all sort of niceties which come by default with the fixupPhase
