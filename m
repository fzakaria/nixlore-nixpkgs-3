From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Mon, 03 Sep 2018 09:18:36 +0000
Message-ID: <45970.rc214624157@nixpkgs.nixlore.dev>
In-Reply-To: <45970.rc214616731@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev> <45970.rc214616731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#discussion_r214624157
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/s6-linux-utils/default.nix b/pkgs/os-specific/linux/s6-linux-utils/default.nix
> @@ -28,16 +23,10 @@ in stdenv.mkDerivation rec {
>    ];
>  
>    postInstall = ''
> -    mkdir -p $doc/share/doc/s6-networking/
> -    mv doc $doc/share/doc/s6-networking/html
> -  '';
> +    # remove all s6 executables from build directory
> +    rm $(find -name "s6-*" -type f -mindepth 1 -maxdepth 1 -executable)

It’s an experiment of mine, being more strict with how build artifacts are handled. The idea is that every file has to be either moved to an output or deleted.
If a future update introduces e.g. an `example` folder, the maintainer will be alerted that there’s new files that should probably go to an output.
