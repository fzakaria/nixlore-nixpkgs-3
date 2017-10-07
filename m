From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container should use systemd-run -M <machine>
Date: Sat, 07 Oct 2017 09:32:42 +0000
Message-ID: <30019.c334922758@nixpkgs.nixlore.dev>
In-Reply-To: <30019@nixpkgs.nixlore.dev>
References: <30019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30019#issuecomment-334922758
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nsenter` and `su` don't give the complete container environment, so I'd consider `nixos-container run` and `nixos-container shell` broken as of now.

I agree with using `systemd-run` for `nixos-container run` and `machinectl shell` for `nixos-container root-login`, which is also what systemd themselves recommend. From the [`machinectl(1)` manpage](https://www.freedesktop.org/software/systemd/man/machinectl.html):

> Note that systemd-run(1) with its --machine= switch may be used in place of the machinectl shell command, and allows non-interactive operation, more detailed and low-level configuration of the invoked unit, as well as access to runtime and exit code/status information of the invoked shell process. In particular, use systemd-run's --wait switch to propagate exit status information of the invoked process. Use systemd-run's --pty switch for acquiring an interactive shell, similar to machinectl shell. In general, systemd-run is preferable for scripting purposes. However, note that systemd-run might require higher privileges than machinectl shell.

There is still a problem with `--pty` merging `stdin`/`stdout` as @edolstra [pointed out](https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-333580999), but I don't think that it's currently resolvable, since other container tools also just use a pty.
