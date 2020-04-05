From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Sun, 05 Apr 2020 23:26:36 +0000
Message-ID: <73763.c609502734@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-609502734
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, though I support using a hardened allocator, this currently makes Firefox crash on startup. This doesn't seem to be scudo specific – I get the same results with jemalloc too – but it's unfortunately challenging to work around (seemingly requires a new mount namespace).

It's well-documented that Firefox uses its own jemalloc allocator which can't be overridden without additional effort (see e.g. the [Whonix wiki](https://www.whonix.org/wiki/Hardened_Malloc#cite_note-1)), but a hard SIGSEGV at startup (with the `firefox` package; the binary packages start the crash reporter) seems somewhat unfortunate. Will continue poking, but for now, anyone wanting to use Firefox with the hardened profile can revert to:

```
environment.memoryAllocator.provider = "libc";
```
