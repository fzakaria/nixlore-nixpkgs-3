From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools can't build CentOS RPMs of current Nix for want of sufficiently recent GCC
Date: Sat, 23 Dec 2017 01:03:26 +0000
Message-ID: <32900.c353697364@nixpkgs.nixlore.dev>
In-Reply-To: <32900@nixpkgs.nixlore.dev>
References: <32900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32900#issuecomment-353697364
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome progress @FRidh!

That said -- and take this with a grain of salt since I'm not an RPM expert -- my understanding is that an OS's RPM distribution is meant to provide a single ABI based on a single glibc / gcc / set of packages, and that for an RPM to be installable by default on a vanilla system it has to adhere to this standard.

[EPEL's contract](https://fedoraproject.org/wiki/History_and_Philosophy_of_EPEL) is that packages in it will never conflict with the base distribution of RPMs, which is why you don't see things like a newer `libcurl` or a newer `gcc` in it.  If a sysadmin wants something from EPEL he just has to update the yum subscription and install a package from it (which may pull in other packages in base + EPEL but will not conflict with the base).

The software collections take a different strategy, by installing a full set of dependencies in `/opt/rh/devtoolset-N/{FHS}` with a newer toolchain and ABI.  I'm not sure what the best practice is for creating RPMs that depend on an SCL, since by doing so they lose the ability to interface safely with the system RPMs.  It's possible @peti knows more about how this works.

In [the documentation](https://access.redhat.com/documentation/en-US/Red_Hat_Developer_Toolset/1/html-single/Software_Collections_Guide/#sect-Building_a_Software_Collection_Locally), it looks like there are some `rpmbuild` support and specfile macros for building RPMs that depend on an SCL:
```
# Build against system packages
$ rpmbuild -ba package.spec

# Build against the SCL in /opt/<provider>/
$ rpmbuild -ba package.spec --define 'scl <name>'
```
The resulting application will then live in `/opt/<provider>/nix/...` in an isolated environment that doesn't touch the system libraries, and running it will require activating the scl to setup LD_LIBRARY_PATH and so on.  What I don't quite understand is where it gets its dependencies and whether we'd need to first rebuild the dependencies?  If rpmbuild has some magical tooling to rebuild the base distro with the newer SCL toolchain on-the-fly that'd be neat, but I don't see it discussed anywhere.  I'll keep digging around.

Another strategy altogether is to try to get nix on master to compile with `c++11` using a bunch of `#ifdef`s and/or removing newer language features, which is hideous and awful, but would mean we could skip the SCL complexity entirely.  At that point we'd just need to handle `libsodium`, either by the  [`#ifdef` strategy](https://github.com/NixOS/nix/pull/1722) or by adding EPEL -- which can be done safely for all `el7` systems.
