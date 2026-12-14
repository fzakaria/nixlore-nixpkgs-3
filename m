From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teamviewer: update, fix teamviewerd startup
Date: Mon, 14 Dec 2026 17:36:45 +0000
Message-ID: <602385.rc4917378063@nixpkgs.nixlore.dev>
In-Reply-To: <602385.patch.a0771eebd135@nixpkgs.nixlore.dev>
References: <602385@nixpkgs.nixlore.dev> <602385.patch.a0771eebd135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602385#discussion_r4917378063
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173645.DEw5oQNcTySarv369CJnHKItv6bFdUSFQl6gsjfh1DE@z>

> diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
> @@ -76,12 +94,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
>  
> +    # wrapstdc++ derives the executable name from $0, which wrapProgram changes.
> +    # Link directly to the binaries (also used by tvw_libcheck) and let
> +    # autoPatchelfHook resolve the C++ runtime from Nixpkgs.
> +    find "$out/share/teamviewer/tv_bin" -lname '*/wrapstdc++' | while IFS= read -r launcher; do
> +      ln -sfn "_$(basename "$launcher")" "$launcher"
> +      test -x "$launcher"

I think using `assertExecutable` here would be a better fit.
