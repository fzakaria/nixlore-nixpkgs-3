From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopro: init at 1.0
Date: Fri, 02 Aug 2019 06:07:16 +0000
Message-ID: <65607.rc309992930@nixpkgs.nixlore.dev>
In-Reply-To: <65607.patch.5b30a10a0c1b@nixpkgs.nixlore.dev>
References: <65607@nixpkgs.nixlore.dev> <65607.patch.5b30a10a0c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65607#discussion_r309992930
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/gopro/default.nix b/pkgs/tools/video/gopro/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 gopro -t $out/bin
> +    wrapProgram $out/bin/gopro \
> +      --suffix-each PATH ":" "${stdenv.lib.makeBinPath [ ffmpeg imagemagick mplayer ]}"

```suggestion
      --prefix PATH ":" "${stdenv.lib.makeBinPath [ ffmpeg imagemagick mplayer ]}"
```
besides that, LGTM
