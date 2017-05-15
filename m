From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Mon, 15 May 2017 10:10:13 +0000
Message-ID: <25526.c301433470@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-301433470
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this check is a bit harder to achieve, because the layout is actually parsed from the rules file rather than from the files in the symbols directory:

```sh-session
$ strace -f -e trace=file setxkbmap dvorak
...ld blurb...
access("/home/aszlig/.Xauthority", R_OK) = 0
open("/home/aszlig/.Xauthority", O_RDONLY) = 4
open("./rules/evdev-C.lst", O_RDONLY)   = -1 ENOENT (No such file or directory)
open("./rules/evdev.lst", O_RDONLY)     = -1 ENOENT (No such file or directory)
open("/nix/store/45p7lzf7ha1ax8wlxhl31v63k8k8hq5b-setxkbmap-1.3.1/share/X11/xkb/rules/evdev-C.lst", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/45p7lzf7ha1ax8wlxhl31v63k8k8hq5b-setxkbmap-1.3.1/share/X11/xkb/rules/evdev.lst", O_RDONLY) = 4
open("/nix/store/45p7lzf7ha1ax8wlxhl31v63k8k8hq5b-setxkbmap-1.3.1/share/X11/xkb/rules/evdev-C", O_RDONLY) = -1 ENOENT (No such file or directory)
open("/nix/store/45p7lzf7ha1ax8wlxhl31v63k8k8hq5b-setxkbmap-1.3.1/share/X11/xkb/rules/evdev", O_RDONLY) = 4
```

So in theory the most reliable way is to use `setxkbmap`, like this:

```bash
setxkbmap -print "$layout" | xkbcomp - - 3>&1 1>&2 2>&3 > /dev/null | sed -n -e '/^Error:/,/^[^\t ]/p'
```

If there are any errors this would print it to stdout, so checking for validity would be a matter of `[ -z "$output" ]`.

Unfortunately, this will require an X display and thus would only work if we'd run it inside an XVFB, which I think is a bit too much for a small check.

Related: https://unix.stackexchange.com/a/43984

So in theory we could also parse the rule files, not sure which one is the better option.

Maybe @lheckemann or @7c6f434c has a better idea?

Also note from the above `strace`: Users can have their own rules which are not necessarily available at the time we're checking this.
