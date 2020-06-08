From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Mon, 08 Jun 2020 10:44:30 +0000
Message-ID: <88577.rc436607290@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436596937@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436596937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436607290
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,104 @@
> [...]
> +  dontBuild = true;
> +  dontUnpack = true;
> +  dontConfigure = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    install -D ${msrc} $out/share/man/man1/grimshot.1

found in `installShellFiles`, neat
