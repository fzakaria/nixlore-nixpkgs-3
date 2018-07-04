From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Wed, 04 Jul 2018 01:27:49 +0000
Message-ID: <42103.rc199988622@nixpkgs.nixlore.dev>
In-Reply-To: <42103.patch.2ec495e943bc@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev> <42103.patch.2ec495e943bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#discussion_r199988622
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
> +      cp -r ${libGL}/lib $out/lib
> +      mv $out/usr/bin $out/bin
> +      rm -rf $out/usr

Nitpick: Since this directory will be empty, you can use `rmdir $out/usr`, also makes sure that we don't accidentally remove something in case it ever installs anything else in /usr.
