From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python37Packages.py3status: Fix prefetch replacements
Date: Sun, 10 Nov 2019 23:36:45 +0000
Message-ID: <62645.rc344522897@nixpkgs.nixlore.dev>
In-Reply-To: <62645.patch.7dca67ac1254@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev> <62645.patch.7dca67ac1254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645#discussion_r344522897
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
> @@ -32,18 +30,11 @@ buildPythonPackage rec {
> [...]
>    doCheck = false;
>    propagatedBuildInputs = [ pytz requests tzlocal i3ipc pydbus pygobject3 pyserial ];
> -  buildInputs = [ file ];
> -  prePatch = ''
> -    sed -i -e "s|'file|'${file}/bin/file|" py3status/parse_config.py
> -    sed -i -e "s|\[\"acpi\"|\[\"${acpi}/bin/acpi\"|" py3status/modules/battery_level.py
> -    sed -i -e "s|notify-send|${libnotify}/bin/notify-send|" py3status/modules/battery_level.py
> -    sed -i -e "s|/usr/bin/whoami|${coreutils}/bin/whoami|" py3status/modules/external_script.py

This must still be patched, right?
