From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Sun, 31 Dec 2017 04:37:58 +0000
Message-ID: <33106.c354584926@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354584926
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seemingly `ftw` is not safe when dealing with multiple processes, particularly mount point detection, even though it's marked as thread-safe in man pages. This has been fixed in 25b35f4ffbe27072ddfdecc7f28cb49bfc6832b0, three days ago, and nixos-unstable channel last advanced four days ago.

This really should not happen: `ftw` with `FTW_MOUNT` should never cross boundaries, but it seems to break when called from child process (?). I'm not sure if it's glibc bug, or some bug in kernel mount namespace code (more likely than former), or intended, but I do hope that nixos-unstable advances as soon as possible.
