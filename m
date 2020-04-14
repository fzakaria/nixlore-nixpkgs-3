From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium-vaapi: init
Date: Tue, 14 Apr 2020 09:29:13 +0000
Message-ID: <85076.rc407996076@nixpkgs.nixlore.dev>
In-Reply-To: <85076.rc407993696@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev> <85076.rc407993696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076#discussion_r407996076
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -12,11 +12,11 @@
> [...]
>  , enableWideVine ? false
> -, useVaapi ? false # test video on radeon, before enabling this
> +, useVaapi ? true
>  , useOzone ? false
>  , cupsSupport ? true
>  , pulseSupport ? config.pulseaudio or stdenv.isLinux
> -, commandLineArgs ? ""
> +, commandLineArgs ? "--disable-accelerated-video-decode --disable-accelerated-video-encode"

Thank you!
