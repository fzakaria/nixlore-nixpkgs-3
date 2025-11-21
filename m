From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 21 Nov 2025 05:46:48 +0000
Message-ID: <43795.c3561493660@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-3561493660
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd merged support for `musl`:

* https://www.phoronix.com/news/systemd-musl-libc
* https://github.com/systemd/systemd/pull/38825

This means that packages that in some way depend on `systemd` no longer need to be patched out for static executables (or use workarounds such as using `elogind`), which should make dependency maintenance of static linking topics easier.
