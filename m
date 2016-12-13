From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs macport version fix
Date: Tue, 13 Dec 2016 18:29:13 +0000
Message-ID: <20706.rc92234044@nixpkgs.nixlore.dev>
In-Reply-To: <20706.patch.558551399df9@nixpkgs.nixlore.dev>
References: <20706@nixpkgs.nixlore.dev> <20706.patch.558551399df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20706#discussion_r92234044
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport-25.1.nix b/pkgs/applications/editors/emacs/macport-25.1.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>      "--enable-mac-app=$$out/Applications"
>    ];
>  
> -  CFLAGS = "-O3 -DMAC_OS_X_VERSION_MAX_ALLOWED=1090";
> +  CFLAGS = "-O3 -DMAC_OS_X_VERSION_MAX_ALLOWED=1090 -DMAC_OS_X_VERSION_MIN_REQUIRED=1090";

This looks a little strange, do we need both?
