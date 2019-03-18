From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Mon, 18 Mar 2019 19:12:48 +0000
Message-ID: <57859.rc266599729@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266539510@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266539510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266599729
X-GitHub-Login: aaronjanse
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

I assume that you are referring to `wrapProgram`. Weird that it works without it now; I couldn't get it to work before.

I still cannot figure out a way to have `ulauncher-toggle` see `wmctrl` when I remove the following:
```
wrapProgram $out/bin/ulauncher-toggle \
  --prefix PATH : "$PATH"
```
