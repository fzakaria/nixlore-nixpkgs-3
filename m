From: "dawidsowa" <dawidsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkpad-scripts: init at 4.12.0
Date: Tue, 25 Feb 2020 22:15:24 +0000
Message-ID: <81007.rc384159532@nixpkgs.nixlore.dev>
In-Reply-To: <81007.rc383720728@nixpkgs.nixlore.dev>
References: <81007@nixpkgs.nixlore.dev> <81007.rc383720728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81007#discussion_r384159532
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thinkpad-scripts/default.nix b/pkgs/tools/misc/thinkpad-scripts/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "thinkpad-scripts";
> +    rev = "v${version}";
> +    sha256 = "08adx8r5pwwazbnfahay42l5f203mmvcn2ipz5hg8myqc9jxm2ky";
> +  };
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "SPHINXBUILD=${python3Packages.sphinx}/bin/sphinx-build"

It seems to me that yes, unless I patch the Makefile

    common-install:
        install -d "$(DESTDIR)/lib/udev/rules.d/"
        install -m 644 81-thinkpad-dock.rules -t "$(DESTDIR)/lib/udev/rules.d/"
    #
        install -d "$(DESTDIR)/lib/udev/hwdb.d/"
        install -m 644 90-X2x0T-keyboard.hwdb -t "$(DESTDIR)/lib/udev/hwdb.d/"
    #
        install -d "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-mutemic-acpi-hook -t "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-rotate-acpi-hook-1-normal -t "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-rotate-acpi-hook-1-rotated -t "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-rotate-acpi-hook-2-normal -t "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-rotate-acpi-hook-2-rotated -t "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-dock-acpi-hook-1-on -t "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-dock-acpi-hook-1-off -t "$(DESTDIR)/etc/acpi/events/"
        install -m 644 thinkpad-dock-acpi-hook-2 -t "$(DESTDIR)/etc/acpi/events/"
    #
        cd desktop && $(MAKE) install
        cd doc && $(MAKE) install
    #
