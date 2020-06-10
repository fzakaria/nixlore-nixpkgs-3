From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Wed, 10 Jun 2020 19:40:10 +0000
Message-ID: <88577.rc438364682@nixpkgs.nixlore.dev>
In-Reply-To: <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r438364682
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,105 @@
> [...]
> +  dontBuild = true;
> +  dontUnpack = true;
> +  dontConfigure = true;
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles ];
> +
> +  installPhase = ''
> +    installManPage ${msrc}

Any reason you didn't move the man-pages to a separate output? (This can be achieved by declaring `outputs = [ "out" "man" ];` and `installManPage` will use the `man`-output automatically).
