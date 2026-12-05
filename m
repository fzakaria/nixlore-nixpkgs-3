From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Sat, 05 Dec 2026 19:27:09 +0000
Message-ID: <594509.rc4812920956@nixpkgs.nixlore.dev>
In-Reply-To: <594509.rc4759147149@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.rc4759147149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r4812920956
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205192709.fYnJyzfTo4qGKH2JCxa2lT4Ix1_jo70MAwd6XW1XmRU@z>

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -10,10 +10,16 @@
> [...]
> +  unzip,
> +  patchelf,
>    gnupg,
>    coreutils,
> -  tor,
> +  util-linux,
> +
> +  # The libraries which the Tor expert bundle of the .deb expects from the

Hi, emmanualrosa. That's not a typo; that's really what the package is called:
https://download.torproject.org/tor/

> tor expert bundle
>
> Includes the tor and pluggable transports binaries, bridge strings, and geoip data used in Tor Browser.
