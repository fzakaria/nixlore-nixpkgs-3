From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glusterfs does not install mount.glusterfs
Date: Tue, 03 Jan 2017 16:10:46 +0000
Message-ID: <21619.c270150894@nixpkgs.nixlore.dev>
In-Reply-To: <21619@nixpkgs.nixlore.dev>
References: <21619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21619#issuecomment-270150894
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The glusterfs derivation does not install mount.glusterfs. So it is not possible to mount glusterfs filesystems.

Possible (just run `glusterfs`), but point taken.

>The makefile that install mount.glusterfs (`/xlators/mount/fuse/utils/Makefile`) concatenates `DESTDIR` and `mountutildir` to find the right directory. For an unknown reason, the configure flags set mountutildir to `$out/sbin` but when executed by the Makefile it get evaluated to `ut/sbin`. So by removing the configureFlag `--with-mountutildir="$out/sbin"` the file get installed properly.

Hm, I guess long long ago it tried to install to global `/sbin` and 
failed. Then I didn't notice the Makefile improvement during the
updates…

>    ```wrapProgram $out/sbin/mount.glusterfs --set PATH "${pkgs.stdenv.lib.makeBinPath [ pkgs.coreutils pkgs.gnused pkgs.attr pkgs.gnugrep]}"```
>Should I do a PR for this or will someone else provide a better fix?

Not sure a better fix is possible here. Yes, a PR would be welcome.
