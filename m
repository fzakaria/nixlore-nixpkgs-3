From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkcast: drop and replace with `xscast`
Date: Sun, 06 May 2018 10:16:18 +0000
Message-ID: <40026.rc186285368@nixpkgs.nixlore.dev>
In-Reply-To: <40026.patch.00ca21e0a096@nixpkgs.nixlore.dev>
References: <40026@nixpkgs.nixlore.dev> <40026.patch.00ca21e0a096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40026#discussion_r186285368
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/xscast/default.nix b/pkgs/applications/video/xscast/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 xscast.sh $out/bin/xscast
> +    install -Dm644 xscast.1 $out/share/man/man1/xscast.1
> +    patchShebangs $out/bin
> +
> +    wrapProgram "$out/bin/xscast" \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ ffmpeg dzen2 xorg.xwininfo xorg.xinput imagemagick ]}}

there is an extra `}` at the end that prevents xscast to find `convert` from `imagemagick`.
