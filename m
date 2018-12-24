From: "globalcitizen" <globalcitizen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document locale issues
Date: Mon, 24 Dec 2018 02:22:42 +0000
Message-ID: <6878.c449677660@nixpkgs.nixlore.dev>
In-Reply-To: <6878@nixpkgs.nixlore.dev>
References: <6878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6878#issuecomment-449677660
X-GitHub-Login: globalcitizen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also having issues. Another vote for documentation!

Based on the linked thread and the nixos packages site I tried:
```
# nix-env -i glibc-locales
installing 'glibc-locales-2.27'
building '/nix/store/rmn12fshpy3wjjpfpbycih7k9kxyjbrb-user-environment.drv'...
created 3492 symlinks in user environment
```

However I still get lots of...
```
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = (unset),
        LANG = "en.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
```

When doing a `nixos-rebuild switch`.

However, adding:
```
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
```
... to `.bashrc` and then restarting a shell and running `nixos-rebuild switch` resolved it.

This is despite the fact my  `/etc/nixos/configuration.nix` already contained the line `i18n.defaultLocale = "en_US.UTF-8";`.

Finally, I can `vi` with unicode. Still haven't got Chinese input working.

This functional/declaractive thing certainly aint the utopia it's billed as. Yet.
