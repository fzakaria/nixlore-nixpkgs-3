From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Sat, 04 Jan 2025 02:13:21 +0000
Message-ID: <83770.c2570006915@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-2570006915
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer to fix this bug instead of patching jabref to work with a bug.

Note that I don't consider *this* issue to be a bug, since setting the socket directory outside of `/tmp` does prevent server spoofing, as mentioned earlier.

However, I *do* consider it a bug if some random desktop application runs PostgreSQL by relying on a compile-time setting to be set in a certain way.

Even if we *would* set the socket directory to `/tmp`, the Unix socket files would conflict with an existing PostgreSQL instance. The application in question really should use a dedicated directory for the socket path, use an abstract socket or no Unix domain socket at all to prevent conflicts.

So looking at the mentioned commit, I would strongly advise to avoid using `/tmp` and instead use something like `mkdir -p` as the socket path if it should only exist while the application is running (which is the intended behaviour from what I can tell).

---

As for how to address this issue for things other than jabref, we could provide two variants of the `postgresql` attribute. One with `/tmp` and another one that is used by the NixOS module. That way if you run eg. a Nix shell using the default `postgresql` attribute, the socket in `/tmp` is used.

However, I'm not so sure whether this is actually a good idea, because most[^1] major GNU/Linux distributions use `/run/postgresql` (or `/var/run/postgresql` which links to `/run/postgresql`):

* [Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/postgresql/-/blob/937999e5c450344f4bf724d9f67f67bafbaa6904/0001-Set-DEFAULT_PGSOCKET_DIR-to-run-postgresql.patch)
* [Debian/Ubuntu](https://sources.debian.org/patches/postgresql-17/17.2-1/51-default-sockets-in-var.patch/)
* [Fedora](https://src.fedoraproject.org/rpms/postgresql17/blob/59ef4a79e0be70744d766355f9d9cb3e5f045fec/f/postgresql-var-run-socket.patch)
* [Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/postgresql/postgresql-17.2.ebuild?id=1f9f1999cdc8ccb94054dec2d2951c7e486aa996#n111)
* [OpenSuSE](https://build.opensuse.org/projects/server:database:postgresql/packages/postgresql17/files/postgresql-var-run-socket.patch?expand=1)

Changing the default back to `/tmp` would not only mean that running `psql` will now fail with Nix on other distributions, but it would also fail if eg. the package is shadowed by another one coming from Nix profile or via Flake.

[^1]: Actually I was looking for a distribution that *doesn't* use `/run/postgresql`, but stopped at some point after the most popular ones since getting info on their source builds is not always that easy. For example I didn't find anything official enough on RHEL, but given that random stuff on the web also refers to that path, I'd assume that even RHEL uses that path.
