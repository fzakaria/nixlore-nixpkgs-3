From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Tue, 23 Jan 2018 10:19:08 +0000
Message-ID: <34023.rc163198145@nixpkgs.nixlore.dev>
In-Reply-To: <34023.rc163111366@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.rc163111366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r163198145
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.1.nix b/pkgs/development/compilers/ghc/8.4.1.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +, libiconv ? null, ncurses
> +
> +, # If enabled, GHC will be built with the GPL-free but slower integer-simple
> +  # library instead of the faster but GPLed integer-gmp library.
> +  enableIntegerSimple ? false, gmp ? null
> +
> +, version ? "8.4.20180115"

The difference is that HEAD is going to be released as 8.6.1, so that new version number will be higher than 8.5.x no matter what "x" is. In case of the 8.4.1 pre-release, the final version is going to be 8.4.1, which will be a version that's lower than what we currently use for the alpha. Arguably, 8.4.0.x would be a better choice for the alpha.
 
Having said that, I don't really care about this issue, because I don't think it makes any difference in practice. :-) People who use the 8.4.1-alpha tend to know what they are doing and won't be confused by this issue, I think.
