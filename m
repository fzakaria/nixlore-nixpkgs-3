From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.time manpage broken
Date: Tue, 04 Oct 2016 12:54:59 +0000
Message-ID: <18986.c251379558@nixpkgs.nixlore.dev>
In-Reply-To: <18986@nixpkgs.nixlore.dev>
References: <18986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18986#issuecomment-251379558
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing `--with-nroff`, but then `result/bin/man emacs` doesn’t render anything anymore. I also tried changing it to `--with-nroff=${groff}/bin/groff`, but then compilation fails. (I thought maybe using the `nroff` binary from the groff distribution enables a compatibility mode.)

The [Arch PKGBUILD](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/man-db) has a very simple configuration, but that is because they don’t have any path sandboxing of course. Hrm.
