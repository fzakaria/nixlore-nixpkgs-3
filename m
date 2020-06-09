From: "Phlogistique" <Phlogistique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Tue, 09 Jun 2020 16:56:41 +0000
Message-ID: <82043.rc437580205@nixpkgs.nixlore.dev>
In-Reply-To: <82043.rc391271873@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev> <82043.rc391271873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#discussion_r437580205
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

Wait, what? That breaks my understanding of Nix.
