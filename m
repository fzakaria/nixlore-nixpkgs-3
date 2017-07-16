From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Sun, 16 Jul 2017 20:49:08 +0000
Message-ID: <27065.c315636028@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-315636028
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working as intended. You're supposed to use `nix-channel --update` manually (you could cron it system-wide or per-user) to manage when updates occur. Trying to get dynamic (impure) behavior out of the nix expression language is difficult for a reason: you're supposed to be getting the same result every time you run a build/rebuild, not different ones. Again, anything dynamic should be happening in the shell, at runtime.

Incidentally, tarballs are cached by nix, and are only refetched when either the ETag changes or `tarball-ttl` (default 3600 seconds) is reached. See https://github.com/NixOS/nix/blob/master/src/libstore/download.cc#L599  Using `nix-collect-garbage -d` is like cluster bombing your system; I really don't advise it, as it blows away the history of every profile on the system, potentially leaving users with broken configs they can no longer rollback. In your case, you're just seeing a side-effect of `nix-store --gc`, where it deletes your nixexprs tarballs that haven't been marked for persistence by the garbage collector, as `nix.nixPath` simply sets an envar, whose contents can't be tracked properly as dependencies for the build.
