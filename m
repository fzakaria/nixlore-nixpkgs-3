From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs run via systemd [user] services see substantially different environment
Date: Sat, 26 Mar 2016 00:04:56 +0000
Message-ID: <7329.c201602598@nixpkgs.nixlore.dev>
In-Reply-To: <7329@nixpkgs.nixlore.dev>
References: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329#issuecomment-201602598
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only `sudo/su` does not work but `git` related functionality provided by magit is failing the same way. Is there any workaround ?

I have been following the instructions from  the nixos wiki, have tried to compare each `env` but without success so far. Emacs (I am actually using `spacemacs`) is totally impractical if launched as a daemon through a systemd service for me.

`git` or `sudo` is indeed working correctly within an eshell buffer (all `env` in the shell looks correct to me).

As a note, my main motivation for trying to run it as a daemon is a strange `tramp` bug causing the "permission denied on /dev/null" syndrome (in the spirit of "who knows" this bug might vanish if ...)
