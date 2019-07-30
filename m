From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopro: init at 1.0
Date: Tue, 30 Jul 2019 23:27:56 +0000
Message-ID: <65607.rc308984983@nixpkgs.nixlore.dev>
In-Reply-To: <65607.rc308981716@nixpkgs.nixlore.dev>
References: <65607@nixpkgs.nixlore.dev> <65607.rc308981716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65607#discussion_r308984983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/gopro/default.nix b/pkgs/tools/video/gopro/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    chmod +x gopro
> +    cp gopro $out/bin
> +    wrapProgram $out/bin/gopro \
> +      --suffix-each PATH ":" "${ffmpeg}/bin ${imagemagick}/bin ${mplayer}/bin"

nothing in particular, was looking at what I could give to wrapProgram, and it seemed to fit my use case.
