From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightworks: init at 14.0.0
Date: Sat, 06 May 2017 12:45:45 +0000
Message-ID: <25552.rc115119691@nixpkgs.nixlore.dev>
In-Reply-To: <25552.patch.a4a63800c858@nixpkgs.nixlore.dev>
References: <25552@nixpkgs.nixlore.dev> <25552.patch.a4a63800c858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25552#discussion_r115119691
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ pkgconfig ]
>      ++ stdenv.lib.optional (!stdenv.isDarwin) alsaLib;
>  
> -  configureFlags = [ "--disable-mac-universal" ];
> +  configureFlags = [ "--disable-mac-universal --enable-cxx" ];

This change should go in a separate commit.
