From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Fri, 13 Mar 2020 16:46:32 +0000
Message-ID: <82043.rc392347497@nixpkgs.nixlore.dev>
In-Reply-To: <82043.rc391271873@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev> <82043.rc391271873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#discussion_r392347497
X-GitHub-Login: c0deaddict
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

Thanks for your review!

I tried moving the CMake to the `configurePhase`, but it needs the `/build/source/app/gui/qt/help_files.qrc` that is build using the `server/ruby/bin/qt-doc.rb` script, which requires `ruby`.. and apparently `buildInputs` are not available in the `configurePhase`.
