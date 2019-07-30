From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopro: init at 1.0
Date: Tue, 30 Jul 2019 23:39:02 +0000
Message-ID: <65607.rc308987311@nixpkgs.nixlore.dev>
In-Reply-To: <65607.rc308928481@nixpkgs.nixlore.dev>
References: <65607@nixpkgs.nixlore.dev> <65607.rc308928481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65607#discussion_r308987311
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/gopro/default.nix b/pkgs/tools/video/gopro/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/bin
> +    chmod +x gopro
> +    cp gopro $out/bin
> +    wrapProgram $out/bin/gopro \
> +      --suffix-each PATH ":" "${ffmpeg}/bin ${imagemagick}/bin ${mplayer}/bin"
> +  '';
> +
> +  meta = with stdenv.lib; {

not in particular, but doesn't seem like too much of a pain to maintain since it just calls out to binaries.
