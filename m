From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Tue, 07 Nov 2017 11:57:52 +0000
Message-ID: <30551.c342461065@nixpkgs.nixlore.dev>
In-Reply-To: <30551@nixpkgs.nixlore.dev>
References: <30551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-342461065
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when I managed to make virtualbox works and after I've updated my environment, I still had the same problem with other application like telegram-desktop that is in my user environment.
```sh
telegram-desktop
Cannot mix incompatible Qt library (version 0x50902) with this library (version 0x50901)
[1]    4213 abort      telegram-desktop
```
It seems that the ``nix-env -u`` do not upgrade  the package even if the Qt lib version has changed.

I found a workaround: uninstall and re-install the package:
```sh
nix-env -e telegram-desktop
nix-env -i telegram-desktop
```
@ebzzry Did you try to uninstall and reinstall virtualbox?
