From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Thu, 10 May 2018 23:25:19 +0000
Message-ID: <21471.c388215356@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-388215356
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a work in progress. The most problematic cases are actually things like gobject-introspection, which is [inherently incompatible with cross-compilation at the architectural level](https://lists.yoctoproject.org/pipermail/yocto/2016-April/029578.html). Things like that work in practice when build == host (build == run), but fail when "really" cross-compiling. The ability to [ban commands in the environment](https://git.exherbo.org/paludis/paludis.git/commit/?h=cross&id=1725c41781dc7148c6410c9a5197e61ada90d835) is the main tool used to fix such issues where possible - for example, [we ban unprefixed pkg-config](https://git.exherbo.org/arbor.git/tree/packages/dev-util/pkg-config/pkg-config-0.29.2-r2.exheres-0#n123) so we can learn what needs patched to respect `--host` and call `${HOST}-pkg-config` instead.

Edit: Also, remember that configure is just shell templated by m4. Exherbo can't "never have configure run programs" - that's in upstream's hands. We can, however, try to detect when they do something incorrect so we can send them a patch - to prefix `pkg-config`, to use `pkg-config` instead of archaic `foo-config` programs, to use the correct include dir, or other such issues.
