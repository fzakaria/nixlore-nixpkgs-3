From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.mpris: 0.4 -> 0.5
Date: Sun, 03 May 2020 19:05:42 +0000
Message-ID: <86124.rc419145437@nixpkgs.nixlore.dev>
In-Reply-To: <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
References: <86124@nixpkgs.nixlore.dev> <86124.patch.b0ac6a009b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86124#discussion_r419145437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
> @@ -2,27 +2,33 @@
> [...]
> +  # strip is not run as always in fixup phase because $out is a file and not a
> +  # directory and mpris.so is not located in $out/lib. Hence, to make sure gcc
> +  # is not referenced in the final output, we use `strip` like this instead of
> +  # just copying it. See:
> +  # https://discourse.nixos.org/t/debug-why-a-derivation-has-a-reference-to-gcc/7009
>    installPhase = ''
> -    cp mpris.so $out
> +    strip --strip-debug mpris.so -o $out

I would just recommend installing it at `$out/share/mpv/scripts` (looking at the [arch package](https://www.archlinux.org/packages/community/x86_64/mpv/), that is where scripts are installed) and adding `share/mpv/scripts` to `stripDebugList` list. And also asking upstream to make the installation directory configurable.

Of course mpv expression might need to be customized.
