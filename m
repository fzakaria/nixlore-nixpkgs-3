From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Wed, 28 Dec 2016 21:14:04 +0000
Message-ID: <21416.c269541768@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269541768
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... So I'm having a hard time deciding what to do about `os::Shell::name`. In the original source it's `"sh"`, but that causes the initial `docker --version` check (and other similar shell invocations at early startup) to fail, because it's not guaranteed that `sh` is on `$PATH`. I suppose we could either depend on `sh` being on `$PATH` via the systemd unit, *or* find some way (via a wrapper or patches to the source) to ensure any invocation of the mesos binaries has `$PATH` setup accordingly.

Another option, and the one I've been experimenting with up to now, is to patch the source so `os::Shell::name` is `"/bin/sh"`. The problem there is that `os::Shell::name` is also used within the `chroot`ed container environments too, which will fail when the container's rootfs doesn't have `/bin/sh`. Now, it crossed my mind that stuff like [`system(3)`](https://linux.die.net/man/3/system) will fail when `/bin/sh` doesn't exist, so maybe we can get away with treating such scenarios as wrong and unsupported; however, that's clearly not what mesos is doing - they expect that, in the case of Docker images, the `Env` setting will setup `$PATH` so that `sh` will resolve. Therefore, I'm inclined to think we shouldn't change that behavior, and thus we should keep `"sh"`. The question now is: by what means shall we ensure `sh` will resolve on the host, which takes us back to the options outlined in the preceding paragraph.

When creating images with our `dockerTools` functions, we should probably just assume that the user is savvy enough to know to set `Env` so that `sh` is on `$PATH`.
