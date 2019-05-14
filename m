From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioneer: update to 20190203
Date: Tue, 14 May 2019 10:26:33 +0000
Message-ID: <58682.rc283729635@nixpkgs.nixlore.dev>
In-Reply-To: <58682.patch.9e2a22ae8739@nixpkgs.nixlore.dev>
References: <58682@nixpkgs.nixlore.dev> <58682.patch.9e2a22ae8739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58682#discussion_r283729635
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pioneer/default.nix b/pkgs/games/pioneer/default.nix
> @@ -1,29 +1,28 @@
> [...]
>  
>    preConfigure = ''
> -     export PIONEER_DATA_DIR="$out/share/pioneer/data";
> -    ./bootstrap
> +    export PIONEER_DATA_DIR="$out/share/pioneer/data";
>    '';
>  
>    enableParallelBuilding = true;

Final change I promise. This one slipped by my attention because of the build system change, sorry. This is no longer required because of `cmake`. From the manual, regarding `enableParallelBuilding`:

> Unless set to false, some build systems with good support for parallel building including cmake, meson, and qmake will set it to true.
