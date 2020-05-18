From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `enableSound` parameter to `dwarf-fortress` derivation
Date: Mon, 18 May 2020 02:23:27 +0000
Message-ID: <87915.rc426340569@nixpkgs.nixlore.dev>
In-Reply-To: <87915.rc426201664@nixpkgs.nixlore.dev>
References: <87915@nixpkgs.nixlore.dev> <87915.rc426201664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87915#discussion_r426340569
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -67,7 +68,8 @@ let
>      substituteInPlace $out/data/init/init.txt \
>        --replace '[INTRO:YES]' '[INTRO:${unBool enableIntro}]' \
>        --replace '[TRUETYPE:YES]' '[TRUETYPE:${unBool enableTruetype}]' \
> -      --replace '[FPS:NO]' '[FPS:${unBool enableFPS}]'
> +      --replace '[FPS:NO]' '[FPS:${unBool enableFPS}]' \
> +      --replace '[SOUND:YES]' '[SOUND:NO]'

Oh, how embarrassing, I squashed my test commit into the contribution. Thank you @Baughn, I've fixed it.
