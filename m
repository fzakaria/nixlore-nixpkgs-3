From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-hl3140cw: init at 1.1.4-0
Date: Sun, 24 Feb 2019 18:12:27 +0000
Message-ID: <55664.rc259633127@nixpkgs.nixlore.dev>
In-Reply-To: <55664.patch.2124b002c672@nixpkgs.nixlore.dev>
References: <55664@nixpkgs.nixlore.dev> <55664.patch.2124b002c672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55664#discussion_r259633127
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hl3140cw/default.nix b/pkgs/misc/cups/drivers/hl3140cw/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    wrapProgram $out/opt/brother/Printers/hl3140cw/lpd/filterhl3140cw \
> +    --prefix PATH ":" ${ stdenv.lib.makeBinPath [ ghostscript a2ps file gnused coreutils ] }
> +
> +
> +    dpkg-deb -x ${cupsdeb} $out
> +
> +    substituteInPlace $out/opt/brother/Printers/hl3140cw/cupswrapper/cupswrapperhl3140cw \
> +		--replace /opt "$out/opt"

This line is indented a single space too much :)
