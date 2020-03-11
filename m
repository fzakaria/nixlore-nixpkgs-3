From: "Phlogistique" <Phlogistique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Wed, 11 Mar 2020 21:14:32 +0000
Message-ID: <82043.rc391271873@nixpkgs.nixlore.dev>
In-Reply-To: <82043.patch.8bbe246516a4@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev> <82043.patch.8bbe246516a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#discussion_r391271873
X-GitHub-Login: Phlogistique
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

I know that is not changed in this PR, but shouldn't the call to CMake go in configurePhase? If you know a technical reason why it can not be in configurePhase, maybe it deserves a comment.
