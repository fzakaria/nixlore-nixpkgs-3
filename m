From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Sun, 19 Jan 2020 01:59:28 +0000
Message-ID: <77761.rc368259569@nixpkgs.nixlore.dev>
In-Reply-To: <77761.rc367756959@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev> <77761.rc367756959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#discussion_r368259569
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -1,82 +1,35 @@
> [...]
> -    cp ../bin/synergys $out/bin
> -    cp ../bin/synergyd $out/bin
> +    mkdir -p $out
> +    cp -r bin $out
>    '';
>  
> -  doCheck = true;
> -  checkPhase = "../bin/unittests";

They used to build automatically, but they removed it from the CMake, I've opened a corresponding issue here:

https://github.com/symless/synergy-core/issues/6620
