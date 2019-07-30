From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopro: init at 1.0
Date: Tue, 30 Jul 2019 23:10:37 +0000
Message-ID: <65607.rc308981239@nixpkgs.nixlore.dev>
In-Reply-To: <65607.patch.5b30a10a0c1b@nixpkgs.nixlore.dev>
References: <65607@nixpkgs.nixlore.dev> <65607.patch.5b30a10a0c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65607#discussion_r308981239
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/gopro/default.nix b/pkgs/tools/video/gopro/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp gopro $out/bin
> +    wrapProgram $out/bin/gopro \
> +      --suffix-each PATH ":" "${ffmpeg}/bin ${imagemagick}/bin ${mplayer}/bin"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Command line interface for processing media filmed on GoPro HERO 3, 4, 5, 6, and 7 cameras.";
> +    homepage = https://github.com/KonradIT/gopro-linux;

Hint: We might remove unquoted URLs. See RFC 45 ;)
