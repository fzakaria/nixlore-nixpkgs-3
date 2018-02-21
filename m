From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Wed, 21 Feb 2018 08:40:48 +0000
Message-ID: <35245.rc169565061@nixpkgs.nixlore.dev>
In-Reply-To: <35245.patch.2b3989f2f0a6@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev> <35245.patch.2b3989f2f0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#discussion_r169565061
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +                                                 lxml
> +                                                 zeroconf ]
> +                                            ++ [ lame
> +                                                 opusTools
> +                                                 faac
> +                                                 flac
> +                                                 sox
> +                                                 vorbisTools ];

Maybe create arguments like `mp3Support ? true, lame` and then use `++ lib.optional mp3Support lame`, so people can disable these optional dependencies.
