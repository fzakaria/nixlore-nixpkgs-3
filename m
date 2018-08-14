From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Tue, 14 Aug 2018 06:41:24 +0000
Message-ID: <45015.rc209842163@nixpkgs.nixlore.dev>
In-Reply-To: <45015.patch.b99b7c5ef85f@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev> <45015.patch.b99b7c5ef85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#discussion_r209842163
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
> @@ -63,14 +63,19 @@ stdenv.mkDerivation rec {
> [...]
>      license = stdenv.lib.licenses.lgpl21Plus;
>      maintainers = [stdenv.lib.maintainers.timokau];
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = stdenv.lib.platforms.unix;
>      homepage = http://linalg.org/;
>    };
> -}
> +} // (if stdenv.isDarwin then {

No need to make this conditional, add a comment instead.
