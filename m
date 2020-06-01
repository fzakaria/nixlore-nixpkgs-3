From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos boot doc: document boot.debug1devices
Date: Mon, 01 Jun 2020 12:54:35 +0000
Message-ID: <73350.c636844852@nixpkgs.nixlore.dev>
In-Reply-To: <73350@nixpkgs.nixlore.dev>
References: <73350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73350#issuecomment-636844852
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's pretty much it, yes. It's basically just a variant of `boot.debug1devices` that fails only after all `neededForBoot` file systems are mounted, which may or may not be beneficial depending on what you're trying to do.

There are some technical details (see [here](https://github.com/NixOS/nixpkgs/blob/48fc7fce1ca8aef3d7ceb33716e71c901438f0d2/nixos/modules/system/boot/stage-1-init.sh#L546-L580)), but those don't really matter. `boot.debug1mounts` fails right before stage 2 is launched, so it can be useful if you want to modify stuff inside the initrd with the system being "as usable as possible". And as a bonus, the file system is mounted for you.

It's also worth pointing out that if you `exit` from the shell launched by `boot.debug1mounts`, `boot.debug1devices`, `boot.debug1`, `debug1` or `boot.shell_on_fail`, the boot will proceed normally, from where that option was handled. So you can, for example, use `boot.debug1mounts` to move system files before starting the rest of the system. And then you can just `exit` and the boot process will proceed as usual, provided you haven't broken anything. This does not apply if you choose the "start an interactive shell *having pid 1*" option, because the new shell is `exec`ed
