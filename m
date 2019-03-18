From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Mon, 18 Mar 2019 19:18:05 +0000
Message-ID: <57859.rc266601745@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266539510@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266539510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266601745
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  doCheck = false;
> +
> +  patchPhase = ''
> +    substituteInPlace setup.py --replace "target_data + 'share/ulauncher/'" "'$out/share/ulauncher/'"
> +    substituteInPlace ulauncher/config.py --replace "VERSION" "${version}"
> +  '';
> +
> +  postInstall = ''

I prefer patching the sources:

https://github.com/NixOS/nixpkgs/blob/0f3146eda73d21a1d3dd6b4a4ed593cab4e1650b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix#L58-L61

But you can also use

```
gappsWrapperArgs+=(--prefix PATH : "${stdenv.lib.makeBinPath [ wmctrl ]}")
```

That will be picked up by `wrapGAppsHook` and will not include everything on the `PATH` (compiler and other stuff).
