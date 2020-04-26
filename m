From: "Nos-" <Nos-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -iA nixos.pinentry_qt5` installs `pinentry` instead of pinentry_qt5
Date: Sun, 26 Apr 2020 11:32:44 +0000
Message-ID: <85712.c619534533@nixpkgs.nixlore.dev>
In-Reply-To: <85712@nixpkgs.nixlore.dev>
References: <85712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85712#issuecomment-619534533
X-GitHub-Login: Nos-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have got trouble with missing pinentry for gpg too.

```
$sudo nix-channel --list
nixos https://nixos.org/channels/nixos-20.03
$ nix-env -iA nixos.pinentry
installing 'pinentry-1.1.0'
these paths will be fetched (0.09 MiB download, 0.28 MiB unpacked):
  /nix/store/7m67j08dpyrd0n058bbdxipn2chvjaif-pinentry-1.1.0-gtk2
  /nix/store/nghfn6cxqa7rv6rkjdxkclfzch8q0plx-pinentry-1.1.0-emacs
  /nix/store/sy0y0ib7iz8dc9j6v1yn5rs4q710i01z-pinentry-1.1.0-gnome3
copying path '/nix/store/nghfn6cxqa7rv6rkjdxkclfzch8q0plx-pinentry-1.1.0-emacs' from 'https://cache.nixos.org'...
copying path '/nix/store/sy0y0ib7iz8dc9j6v1yn5rs4q710i01z-pinentry-1.1.0-gnome3' from 'https://cache.nixos.org'...
copying path '/nix/store/7m67j08dpyrd0n058bbdxipn2chvjaif-pinentry-1.1.0-gtk2' from 'https://cache.nixos.org'...
building '/nix/store/6sgnzvwx7mvk09pa2pa85gnb5xi8db2h-user-environment.drv'...
created 2 symlinks in user environment
```

```
$ gpg --clear-sign test.txt
gpg: WARNUNG: Unsichere Zugriffsrechte des Home-Verzeichnis `/home/###/.gnupg'
gpg: "###############" wird als voreingestellter geheimer Signaturschlüssel benutzt
gpg: Beglaubigung fehlgeschlagen: Kein Pinentry
gpg: test.txt: clear-sign failed: Kein Pinentry
```
"#"-Symbols are placeholders for private stuff.
The German Text means: **No pinentry, gpg cannot do its work.**


Of course my /etc/nixos/configuration contains:
```
  programs.gnupg.agent = {
    enable = true;
#    enableSSHSupport = true;
    pinentryFlavor = "tty";
  };
```
(And there is no other direct instruction to install any pinentry-package)

Maybe this is interesting too:
```
$ nix-env -iA nixos.pinentry_qt5
replacing old 'pinentry-1.1.0'
installing 'pinentry-1.1.0'
building '/nix/store/abfyrji1vgfgh1r2q7p0lx9n8zibr3kg-user-environment.drv'...
created 2 symlinks in user environment
```
expected behaviour: installing of pinentry_qt5 should install pinentry_qt5 and not pinentry

**wanted behaviour:** gpg should ask me for the passphrase and work.
