From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Tue, 03 Jul 2018 13:59:17 +0000
Message-ID: <42103.rc199817367@nixpkgs.nixlore.dev>
In-Reply-To: <42103.patch.2ec495e943bc@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev> <42103.patch.2ec495e943bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#discussion_r199817367
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/glava/default.nix b/pkgs/applications/misc/glava/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    installFlags = [
> +      "DESTDIR=$(out)"
> +    ];
> +
> +    fixupPhase = ''
> +      mkdir -p $out/bin
> +
> +      ln -sT $out/usr/bin/glava $out/bin/glava

Binaries shouldn't be in $out/usr/bin in any case, so you should move it to $out/bin/glava instead and remove the /usr folder
