From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Sun, 14 Jun 2020 06:45:14 +0000
Message-ID: <82043.rc439797816@nixpkgs.nixlore.dev>
In-Reply-To: <82043.rc391271873@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev> <82043.rc391271873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#discussion_r439797816
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -71,17 +67,16 @@ mkDerivation rec {
> [...]
>  
> -      lrelease SonicPi.pro
> -      qmake SonicPi.pro
> -
> -      make
> +      mkdir build
> +      pushd build
> +        cmake -G "Unix Makefiles" ..

Seems fine with me in the buildPhase
