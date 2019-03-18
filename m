From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Mon, 18 Mar 2019 19:27:06 +0000
Message-ID: <57859.rc266605015@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266539510@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266539510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266605015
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

> But you can also use... gappsWrapperArgs

Fixed.

> I prefer patching the sources

How do I access `$out` for substitution in a git diff?
