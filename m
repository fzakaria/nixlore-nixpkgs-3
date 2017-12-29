From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 15:03:09 +0000
Message-ID: <33132.rc159070244@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc159023472@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc159023472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159070244
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  postPatch = ''
> +    # patch RtAudio include
> +    sed src/core/AudioInterface.cpp -i -e "s@RtAudio.h@rtaudio/RtAudio.h@"
> +
> +    # otherwise we will not find the fonts and pulgins
> +    sed src/asset.cpp -i -e "46s@.*@dir = \"$out/share\"\;@"
> +    sed src/asset.cpp -i -e "49s@.*@dir = \"$out/share\"\;@"

I replace a specific line here. Not sure how to do that with `substituteInPlace`.
