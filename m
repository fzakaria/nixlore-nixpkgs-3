From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Wed, 10 Jun 2020 19:42:00 +0000
Message-ID: <88577.rc438365645@nixpkgs.nixlore.dev>
In-Reply-To: <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r438365645
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,105 @@
> [...]
> +  format = "other";
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  propagatedBuildInputs = [ python3Packages.i3ipc ];
> +
> +  installPhase = ''
> +    install -Dm 0755 $src/contrib/${lname}.py $out/bin/${lname}.py

Is it intentional that you've preserved the `.py`-extension of `inactive-windows-transparency`?
