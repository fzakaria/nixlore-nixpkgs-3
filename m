From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 25 Mar 2019 00:53:59 +0000
Message-ID: <57033.rc268464003@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc266978107@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc266978107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r268464003
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  doCheck = false;
> +
> +  # Patch a relative path referring to a Javascript file, to be absolute.
> +  patchPhase = ''
> +    sed -i "s_\['\./nodejs_['$out/lib/nodejs_" mkchromecast/video.py
> +  '';
> +
> +  installPhase = with lib; let

If I use this it tries to use the makefile which doesn't have an appropriate target because it's not meant for building. Should I still use `postInstall`? How do I ideally get around the issue above if so?
