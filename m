From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji-blob-bin: init at 2019-06-14-Emoji-12
Date: Fri, 21 Feb 2020 06:06:15 +0000
Message-ID: <69734.rc382411368@nixpkgs.nixlore.dev>
In-Reply-To: <69734.patch.27e52af5a5d5@nixpkgs.nixlore.dev>
References: <69734@nixpkgs.nixlore.dev> <69734.patch.27e52af5a5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69734#discussion_r382411368
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -127,4 +127,28 @@ in
> [...]
> +      sha256 = "0snvymglmvpnfgsriw2cnnqm0f4llav0jvzir6mpd17mqqhhabbh";
> +    };
> +
> +    dontUnpack = true;
> +
> +    installPhase = ''
> +      mkdir -p $out/share/fonts/blobmoji
> +      cp $src $out/share/fonts/blobmoji/Blobmoji.ttf

`install -D $src $out/share/fonts/blobmoji/Blobmoji.ttf`
