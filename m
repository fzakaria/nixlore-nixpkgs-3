From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ir.lv2: 1.2.2 -> 1.2.3
Date: Sat, 25 Feb 2017 23:12:51 +0000
Message-ID: <23178.rc103091053@nixpkgs.nixlore.dev>
In-Reply-To: <23178.patch.53dea6910b49@nixpkgs.nixlore.dev>
References: <23178@nixpkgs.nixlore.dev> <23178.patch.53dea6910b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23178#discussion_r103091053
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ir.lv2/default.nix b/pkgs/applications/audio/ir.lv2/default.nix
> @@ -1,15 +1,15 @@
> [...]
> +    url = "https://github.com/tomszilagyi/ir.lv2/archive/${version}.tar.gz";
> +    sha256 = "133pfzs82dd60pnxk99ig3dwwkczir2w55zcflkhs8kw10p34m99";
>    };
>  
> -  buildInputs = [ fftw gtk lv2 libsamplerate libsndfile pkgconfig zita-convolver ];
> +  buildInputs = [ fftw gtk2 lv2 libsamplerate libsndfile pkgconfig zita-convolver ];
>  
>    buildPhase = ''

I would use postBuild instead:

```
postBuild = "make convert4chan"
```
