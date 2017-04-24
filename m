From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Mon, 24 Apr 2017 14:30:46 +0000
Message-ID: <24944.rc112961375@nixpkgs.nixlore.dev>
In-Reply-To: <24944.r34312265@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.r34312265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r112961375
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -23,17 +23,29 @@ let
> [...]
> -        if [ -d "$path/bin" ]; then
> -          cd "$path/bin"
> -          for prg in *; do
> -            if [ -f "$prg" ]; then
> -              rm -f "$out/bin/$prg"
> -              makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set PYTHONHOME "$out"
> -            fi
> +      # Generate new wrapper scripts for the all the executables found in our

I don't understand why this modification is a part of this PR. Is this change *necessary* after the modification of `makeWrapper`? Does it depend on the change of `makeWrapper`? If either of these answers is "no", then this modification should be a separate PR.
