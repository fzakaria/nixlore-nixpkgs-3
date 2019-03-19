From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 03:47:11 +0000
Message-ID: <57859.rc266722516@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266539510@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266539510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266722516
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

The latest commit should fix this https://github.com/NixOS/nixpkgs/pull/57859/commits/9d512365a96a62dcc3b40eaef31c7b66c1c14d78
