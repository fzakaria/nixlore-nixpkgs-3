From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi-cli: Init at 1.1.1
Date: Fri, 23 Nov 2018 20:19:06 +0000
Message-ID: <50892.rc236014749@nixpkgs.nixlore.dev>
In-Reply-To: <50892.patch.0da6575a63d5@nixpkgs.nixlore.dev>
References: <50892@nixpkgs.nixlore.dev> <50892.patch.0da6575a63d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50892#discussion_r236014749
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-cli/default.nix b/pkgs/applications/video/kodi-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -a kodi-cli $out/bin
> +    wrapProgram $out/bin/kodi-cli --prefix PATH : ${stdenv.lib.makeBinPath [ curl bash ]}
> +    cp -a playlist_to_kodi $out/bin
> +    wrapProgram $out/bin/playlist_to_kodi --prefix PATH : ${stdenv.lib.makeBinPath [ curl bash gnome3.zenity jq youtube-dl]}

```suggestion
    wrapProgram $out/bin/playlist_to_kodi --prefix PATH : ${stdenv.lib.makeBinPath [ curl bash gnome3.zenity jq youtube-dl ]}
```
(nitpick)
