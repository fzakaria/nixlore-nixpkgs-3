From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_4: drop
Date: Fri, 01 Jan 2027 20:49:19 +0000
Message-ID: <604795.rc5118828335@nixpkgs.nixlore.dev>
In-Reply-To: <604795.patch.43c2995dc03f@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev> <604795.patch.43c2995dc03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795#discussion_r5118828335
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101204919.OO82NhLFQTWKbhe3uxUz2VhoDya2dg4CQaDxNel7ihs@z>

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -421,13 +418,8 @@ assert withGPLv3 -> withGPL && withVersion3;
> [...]
> -assert
> -  buildFfmpeg
> -  -> buildAvcodec && buildAvfilter && buildAvformat && (buildSwresample || buildAvresample);
> -assert
> -  buildFfplay
> -  ->
> -    buildAvcodec && buildAvformat && buildSwscale && (buildSwresample || buildAvresample) && withSdl2;
> +assert buildFfmpeg -> buildAvcodec && buildAvfilter && buildAvformat && buildSwresample;

And any reason why the formatting was changed here?
