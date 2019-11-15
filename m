From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xerox6280: init at 1.0-1
Date: Fri, 15 Nov 2019 17:40:05 +0000
Message-ID: <73465.rc346935884@nixpkgs.nixlore.dev>
In-Reply-To: <73465.patch.4ca73ab2588b@nixpkgs.nixlore.dev>
References: <73465@nixpkgs.nixlore.dev> <73465.patch.4ca73ab2588b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73465#discussion_r346935884
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/xerox6280/default.nix b/pkgs/misc/cups/drivers/xerox6280/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.xerox.com/;
> +    description = "Print drivers for Xerox Phaser 6280 (DN/DT/N)";
> +    license = licenses.unfreeRedistributable;
> +    platforms = stdenv.lib.platforms.linux;
> +    downloadPage = https://www.support.xerox.com/support/phaser-6280/downloads/enus.html?operatingSystem=linux&fileLanguage=en;

Unquoted URLs are soon going to be deprecated from *Nixpkgs*. See https://github.com/NixOS/rfcs/pull/45.

The change (and to `meta.homepage`) is simply to quote the URL.
