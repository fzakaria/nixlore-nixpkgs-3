From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Tue, 23 Jan 2018 18:18:34 +0000
Message-ID: <34167.rc163331224@nixpkgs.nixlore.dev>
In-Reply-To: <34167.rc163303905@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.rc163303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r163331224
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pygtk
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--set LD_LIBRARY_PATH ${libX11}/lib:${libXtst}/lib"

Do you mean `patchelf`? If so, there is no ELF to patch.

https://github.com/wavexx/screenkey/blob/1b9d6c2dc1e4e9c39d85d756796bc8f54febeb97/Screenkey/xlib.py#L9
