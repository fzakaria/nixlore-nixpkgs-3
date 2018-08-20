From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile: locale.Error: unsupported locale setting
Date: Mon, 20 Aug 2018 17:16:47 +0000
Message-ID: <41784.c414394214@nixpkgs.nixlore.dev>
In-Reply-To: <41784@nixpkgs.nixlore.dev>
References: <41784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41784#issuecomment-414394214
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have qtile installed in environment.systemPackages and it works fine (Linux 4.16.11, NixOS, 18.09.git.0e326d3 (Jellyfish)):

Installing it in my systemPackages is not an option for me since I use home-manager.
I just checked after this long while and the situation is still the same:
```
$ qtile --version
Traceback (most recent call last):
  File "/nix/store/226yd49pimppq30yr9cx9s4wm0qcskgn-qtile-0.12.0/bin/..qtile-wrapped-wrapped", line 8, in <module>
    from libqtile.scripts.qtile import main
  File "/nix/store/226yd49pimppq30yr9cx9s4wm0qcskgn-qtile-0.12.0/lib/python2.7/site-packages/libqtile/scripts/qtile.py", line 31, in <module>
    locale.setlocale(locale.LC_ALL, locale.getdefaultlocale())  # type: ignore
  File "/nix/store/9qjc0d5557h3dkpsvfq98b2k96lnb6pw-python-2.7.15/lib/python2.7/locale.py", line 581, in setlocale
    return _setlocale(category, locale)
locale.Error: unsupported locale setting
```
I assume we can workaround this by exporting LOCALE_ARCHIVE as described here https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-400657551
