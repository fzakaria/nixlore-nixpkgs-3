From: "sargon" <sargon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullmailer + service: init at 2.0
Date: Mon, 01 May 2017 20:27:56 +0000
Message-ID: <25381.rc114194619@nixpkgs.nixlore.dev>
In-Reply-To: <25381.rc114119882@nixpkgs.nixlore.dev>
References: <25381@nixpkgs.nixlore.dev> <25381.rc114119882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25381#discussion_r114194619
X-GitHub-Login: sargon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/nullmailer/default.nix b/pkgs/servers/mail/nullmailer/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # for hardcoded absolute references to its own binary farm, e.g. sendmail binary is
> +  # calling nullmailer-inject binary. Since we can't configure inside the store of
> +  # the derivation we need both directories in the root, but don't want to put them there
> +  # during install, hence we have to fix mumbling inside the install directory.
> +  # This is kind of a hack, but the only way I know of, yet.
> +  postInstall = ''
> +    rm -rf $out/var/ $out/etc/
> +    mv $out/$out/* $out/

I am not sure what you want to say. $out/$out is not empty at all and the movement is necessary, because of the (broken?) build system of nullmailer. But the comment above should cover that.
