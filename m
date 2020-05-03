From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.mpris: 0.4 -> 0.5
Date: Sun, 03 May 2020 20:22:49 +0000
Message-ID: <86124.rc419154907@nixpkgs.nixlore.dev>
In-Reply-To: <86124.rc419145437@nixpkgs.nixlore.dev>
References: <86124@nixpkgs.nixlore.dev> <86124.rc419145437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86124#discussion_r419154907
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

No need to block this on their response, we can always cherry pick the commit once they merge it.
