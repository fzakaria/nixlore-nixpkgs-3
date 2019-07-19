From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 19:54:16 +0000
Message-ID: <64962.rc305503560@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305223989@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305223989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305503560
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +let
> +
> +  libh3_path =
> +    if stdenv.hostPlatform.isLinux then "${pkgs.h3}/lib/libh3.so.1"
> +    else if stdenv.hostPlatform.isDarwin then "${pkgs.h3}/lib/libh3.1.dylib"
> +    else throw "Package is not compatible with the ${stdenv.hostPlatform.system}";

I'm worried about other platforms like Windows. I'll update the platforms to point to only Unix and Darwin then for now and avoid throwing this error.
