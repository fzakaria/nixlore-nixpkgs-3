From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Thu, 04 Dec 2014 15:16:56 +0000
Message-ID: <5078.c65646390@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65646390
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of a chroot requires that Nix is run as root (see description for `build-use-chroot` option in [Nix User's Guide](http://nixos.org/nix/manual/)).
`xvfb-run` with `-a` option allocates a fresh display number for the server. Unfortunately, allocation logic below simply scans lock files in `/tmp` but not create a lock file. `Xvfb` does create the lock file with given display number. If two processes try to allocate display numbers simultaneously, they result in the same display number. `Xvfb` fails if it cannot create a lock file.

```
# Find a free server number by looking at .X*-lock files in /tmp.
find_free_servernum() {
    # Sadly, the "local" keyword is not POSIX.  Leave the next line commented in
    # the hope Debian Policy eventually changes to allow it in /bin/sh scripts
    # anyway.
    #local i

    i=$SERVERNUM
    while [ -f /tmp/.X$i-lock ]; do
        i=$(($i + 1))
    done
    echo $i
}
...
SERVERNUM=$(find_free_servernum)
...
XAUTHORITY=$AUTHFILE Xvfb ":$SERVERNUM" $XVFBARGS $LISTENTCP >>"$ERRORFILE" \
  2>&1 &
...
DISPLAY=:$SERVERNUM XAUTHORITY=$AUTHFILE "$@" 2>&1
```

(from `$(xvfb_run)/bin/.xvfb-run-wrapped`)

I encountered several errors when I ran `nix-env` with `-j 4` option before introducing the `flock`.
