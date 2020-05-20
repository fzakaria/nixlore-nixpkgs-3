From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Wed, 20 May 2020 18:43:29 +0000
Message-ID: <88101.c631655120@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-631655120
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `gnome-terminal` installed, afaik the only use case I'm getting an error related to this so far is when signing with gpg where it needs to ask for passphrase.

Here's some output when signing a commit
```
May 20 14:38:00 gpg-agent[24583]: command 'PKSIGN' failed: Inappropriate ioctl for device <Pinentry>
May 20 14:38:00 gpg-agent[24583]: failed to read the secret key
May 20 14:38:00 gpg-agent[24583]: failed to unprotect the secret key: Inappropriate ioctl for device
May 20 14:38:00 gpg-agent[2948]: Failed to lookup password for key n/{{fingerprint}} with secret service: Unknown or unsupported transport “disabled” for address “disabled:”
May 20 14:38:00 gpg-agent[2948]: No Gcr System Prompter available, falling back to curses
```
Running pinentry directly
```
❯ /nix/store/wy6ixcj6zc08lahq8lk2g0in2pk9ds1g-pinentry-1.1.0-gnome3/bin/pinentry
No $DBUS_SESSION_BUS_ADDRESS found, falling back to curses
OK Pleased to meet you
^C
```
If I revert this commit, `$DBUS_SESSION_BUS_ADDRESS` is available to the whole user environment for me.
