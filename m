From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Sat, 02 Nov 2019 23:34:00 +0000
Message-ID: <72597.c549090562@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549090562
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.gnupg.agent.enable = true` configures a per-user systemd.socket, which should spawn a pinentry.

To fix systems where this isn't configured properly, we could think about hardcoding gpg to the pinentry `ncurses` flavor, so we provide at least some usable pinentry - it currently seems to try to execute one from `${gpg.out}`, which is stupid:

```
execve("/nix/store/rv2ihwxj7siybjv6558n8wqf853w01az-gnupg-2.2.17/bin/pinentry", ["pinentry"], 0x7ffff0004360 /* 53 vars */) = -1 ENOENT (No such file or directory)
```

--

```
-  pinentry-gnome = (stdenv.lib.getOutput "gnome" pinentry);
+  pinentry-gnome = (stdenv.lib.getOutput "gnome3" pinentry);
```
is definitely a bug - the output is called `gnome3` - no idea why `stdenv.lib.getOutput` doesn't fail eval.

@jtojnar mind filing a PR?
