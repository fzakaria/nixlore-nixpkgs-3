From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trivial: tiny cleanups and fixes
Date: Wed, 07 Nov 2018 14:40:35 +0000
Message-ID: <49864.rc231530331@nixpkgs.nixlore.dev>
In-Reply-To: <49864.patch.d2d80e6d308b@nixpkgs.nixlore.dev>
References: <49864@nixpkgs.nixlore.dev> <49864.patch.d2d80e6d308b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49864#discussion_r231530331
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -18,7 +18,7 @@
>  ## optional libraries
>  
>  , alsaSupport ? stdenv.isLinux, alsaLib
> -, pulseaudioSupport ? true, libpulseaudio
> +, pulseaudioSupport ? stdenv.isLinux, libpulseaudio

Commit message should be descriptive like "firefox: disable pulseaudio support on non-Linux by default"
