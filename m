From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse3: use /etc/fuse.conf for configuration
Date: Sun, 07 Apr 2019 05:09:43 +0000
Message-ID: <59043.c480559953@nixpkgs.nixlore.dev>
In-Reply-To: <59043@nixpkgs.nixlore.dev>
References: <59043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59043#issuecomment-480559953
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Review per top comment in `PULL_REQUEST_TEMPLATE.md` and `doc/reviewing-contributions.xml`)

##### Reviewed points

- [ ] package name fits guidelines *(no change)*
- [ ] package version fits guidelines *(no change)*
- [x] package build on `x86_64-linux`
- [x] executables tested on `x86_64-linux` (only `fusermount3`)
- [x] all depending packages build: *only `sshfs` package for testing!*

##### Possible improvements

* I'm not sure if it might be wiser to set the path to fuse.conf with the compiler flag `-DFUSE_CONF=/etc/fuser.conf`.
    * It would probably be more robust than patching build system scripts (the patched file might changed in newer fuse versions).
    * It would hardcode the sysconfig path `/etc` in CC flags making this path harder to be changed.
    * The build system also uses -DFUSE_CONF to set this path. I tested this and using `NIX_CFLAGS_COMPILE="-DFUSE_CONF=\"/etc/fuse.conf\""` prevails over the FUSE_CONF setting of fuse's build scripts, but I don't how if this precedence can be guaranteed at all times.

##### Comments

* Tested with nixos-unstable and nixos-19.03, with sshfs (that is based on fuse3) with the `user_allow_other` option in `/etc/fuse.conf`. It works great.
* I suggest backporting this to 19.03, maybe even 18.09 if it merges without conflicts.
* Ping fuse maintainer @primeos
