From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DynamicUser is broken
Date: Tue, 13 Nov 2018 14:55:33 +0000
Message-ID: <50273.c438294576@nixpkgs.nixlore.dev>
In-Reply-To: <50273@nixpkgs.nixlore.dev>
References: <50273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50273#issuecomment-438294576
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After hacking around with @Mic92 this turns out to be a cache invalidation problem.
See https://github.com/systemd/systemd/issues/10740#issuecomment-438237734

Since we only use `nscd` for tricking `libc` to load nss modules from an absolute path, and actually
not for its caching behaviour  the recommended course of action seems to be to disable all caching that `nscd` provides (at least for passwd and group, perhaps not for host)

This is already disabled when `sssd` is enabled (https://github.com/NixOS/nixpkgs/blob/61d125b8425da501f07765197186ed7351a55f48/nixos/modules/services/misc/nscd-sssd.conf)

So the simplest option seems to be to also use this config when `sssd` is _disabled_.

**Note (this should probably be documented somewhere)**  we can't fully disable the cache, as then `nscd` will not preload the `nss-modules`,  and delegate that to `glibc` instead, which will cause  `glibc` to not be able to find the modules, as they are not in the global `LD_LIBRARY_PATH`.   To trick `nscd` into loading these modules from a pure path, we _enable_ caching but set all `ttls` to `0`.
