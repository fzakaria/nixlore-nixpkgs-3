From: "philip-wernersbach" <philip-wernersbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Tue, 25 Oct 2016 23:35:44 +0000
Message-ID: <19064.c256209691@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-256209691
X-GitHub-Login: philip-wernersbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two more issues with this:
1. `nixos.patch` replaces `cp` with `@cp@` in `src/launcher/fetcher.cpp`, but the Nix expression doesn't `substituteInPlace` `@cp@` in `src/launcher/fetcher.cpp`. `--subst-var-by cp    ${coreutils}/bin/cp` needs to be added to the `substituteInPlace` command for `src/launcher/fetcher.cpp`.
2. `nixos.patch` breaks the Mesos containerizer by replacing `os::Shell::name` in `3rdparty/stout/include/stout/os/posix/shell.hpp` with an absolute path to the Nix package that `mesos` is built with. The Mesos containerizer executes the shell referenced by `os::Shell::name` as the container command, so unless the container has the exact same Nix shell package in it, it won't work. I was able to work around this by adding a new variable to `os::Shell` that is set to `sh`, and then changing `src/slave/containerizer/mesos/launch.cpp` to reference this new variable instead of `os::Shell::name`. This is a quick workaround, but probably not the best way to do it.
