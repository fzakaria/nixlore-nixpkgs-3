From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Mon, 22 Jan 2018 14:02:48 +0000
Message-ID: <31263.c359431741@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-359431741
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 0.01% which can't be fixed automagically should be reported to developers.

This is not how it works. You could use the same argument against fixing this at all.

> I'm sure 99.9% of the apps don't checksum their start scripts and make the same error of

Executables themselves might not, but apps that download those executables can and do checksum contents to verify file integrity. Steam does that. If you repair game data inside Steam interface, this patch will be reverted and you'll be notified about corrupted game data.

> Adding NIX_* version just makes the problem worse by adding another place to fuck it up.

These are private to Nix. Only Nix-aware tools ever override it, unless environment is completely wiped.

> LD_LIBRARY_PATH is a list, if I, as a developer, override it instead of adding my stuff to the front of it - its my fuckup.

It doesn't matter: NixOS users can't play games that work on other Linux distributions. NixOS users can't use tools that work elsewhere, like `platformio` with `avrdude`. That's all that matters. It's not very effective to blame others, even if you're right.

Most important of all: executing some code in response to some app doing something (e.g. writing a daemon that responds to ~/.local/share/Steam events via `inotify` and patches script wrappers) is a very flaky solution, for the reasons described above. And it will have to know about every app that might require that, and it will do a lot of unnecessary work. Userspace daemons should not be required to run a game or use a tool.

The only other viable solution is to make `LD_LIBRARY_PATH` append only, by patching `setenv`. I think it's potentially troublesome (we might want to override `LD_LIBRARY_PATH`, or let someone do that), and complex (changes environment semantics for a specific case). Hence this patch.
