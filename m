From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Sat, 25 Apr 2020 09:43:05 +0000
Message-ID: <43607.c619352068@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-619352068
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't really populate nss modules to a mutable store path, and add this to `LD_LIBRARY_PATH`. This would bite us every time we try run a binary linked against another glibc version (similar to how we have this problem with OpenGL drivers), as explained in https://github.com/NixOS/nixpkgs/issues/55276.

https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-460722492 says `nscd` is the way to provide these in a ABI-neutral way, and on NixOS, we do that by enabling nscd, setting `LD_LIBRARY_PATH` to nss modules for `nscd.service` (only), and rely on "common userland" to take the lookup route via nscd.

Having the uid lookup via `ps -fp $(pgrep nscd)` still makes me think it should work for "common userland". Could it be `getent` is somewhat special here, not using `nscd` on purpose (as it's a glibc low-level util)?

On the other hand, the initial report says "ping" for `wins` is broken, so /that/ would be an example of a broken "common userland" application. @xastor, if you could get me an `strace` output of the ping command, and a `systemctl cat nscd.service` to see how `LD_LIBRARY_PATH` looks there (and what's in these folders), I could guess.

If I'd get a reproducer VM config, I could even debug it by myself ;-)
