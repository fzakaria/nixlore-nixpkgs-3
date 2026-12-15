From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] circuit-artist: 1.0.5-unstable-2026-07-07 -> 1.0.5-unstable-2026-12-16, add darwin support
Date: Tue, 15 Dec 2026 14:27:37 +0000
Message-ID: <602756.rc4930990773@nixpkgs.nixlore.dev>
In-Reply-To: <602756.rc4930506304@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev> <602756.rc4930506304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756#discussion_r4930990773
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215142737.bFfrzE99RJdaRU9Ns_k_TgGjGCZpNqojGUiTuBTDyaw@z>

> diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
> @@ -6,60 +6,94 @@
> [...]
> +  postFixup = ''
> +    wrapProgram ${
> +      if stdenv.hostPlatform.isDarwin then
> +        ''"$out/Applications/Circuit Artist.app/Contents/MacOS/ca"''
> +      else
> +        ''"$out/bin/circuit-artist"''
> +    } \
> +      "''${gappsWrapperArgs[@]}" \

Yes, you are correct and I agree. I wasn't entirely happy with it either. Please take a look if this approach looks better.
