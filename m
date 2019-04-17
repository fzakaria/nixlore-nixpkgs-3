From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dedup: init at 1.0
Date: Wed, 17 Apr 2019 01:17:44 +0000
Message-ID: <59752.rc276048617@nixpkgs.nixlore.dev>
In-Reply-To: <59752.patch.ea5f38eea11e@nixpkgs.nixlore.dev>
References: <59752@nixpkgs.nixlore.dev> <59752.patch.ea5f38eea11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59752#discussion_r276048617
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dedup/default.nix b/pkgs/tools/backup/dedup/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0wd4cnzhqk8l7byp1y16slma6r3i1qglwicwmxirhwdy1m7j5ijy";
> +  };
> +
> +  makeFlags = [
> +    "CC:=$(CC)"
> +    "PREFIX=${placeholder "out"}"
> +    "MANPREFIX=${placeholder "out"}/share/man"
> +  ] ++ stdenv.lib.optional (openmp != null) [

I'm not sure I understand the value of making openmp optional if you unconditionally pass it in in `all-packages.nix`.
