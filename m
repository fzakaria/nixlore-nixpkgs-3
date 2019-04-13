From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Sat, 13 Apr 2019 19:51:56 +0000
Message-ID: <57033.rc275130174@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc266982461@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc266982461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r275130174
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13703,6 +13703,13 @@ in
>  
>    minio = callPackage ../servers/minio { };
>  
> +  mkchromecast = callPackage ../applications/networking/mkchromecast {
> +    alsaSupport    = config.mkchromecast.alsaSupport or false;
> +    systemTray     = config.mkchromecast.systemTray or true;
> +    ffmpegSupport  = config.mkchromecast.ffmpegSupport or true;
> +    youtubeSupport = config.mkchromecast.youtubeSupport or true;

Why did you just mark this as resolved?
