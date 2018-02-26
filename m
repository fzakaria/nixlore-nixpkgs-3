From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_udisks2:_2.1.6_=E2=86=92_2.7.6?=
Date: Mon, 26 Feb 2018 15:02:12 +0000
Message-ID: <35551.c368531399@nixpkgs.nixlore.dev>
In-Reply-To: <35551@nixpkgs.nixlore.dev>
References: <35551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35551#issuecomment-368531399
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure on whether to prefer patching via `@path@` or the use of `wrapProgram`, but thats personal preference ;-)

I have had my own share of problems with wrappers so my perspective is little skewed. I agree that it is cleaner than the `force-path.patch` hack.

The optimal solution would be changing each individual executable in the source code to absolute path but of course that is laborious, and unless udisk calls the executables repeatedly, getting rid of `PATH` look-up overhead is not worth the trouble. However, for the `libblockdev`, which does not have a daemon, we will have to do that anyway, if we want to allow usage outside of `udisks`.

Maybe we could make the paths `./configure`able and try to upstream it?
