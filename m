From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taskwarrior shell tab complete doesnt work anymore
Date: Wed, 10 Jan 2018 16:41:21 +0000
Message-ID: <33704.c356660408@nixpkgs.nixlore.dev>
In-Reply-To: <33704@nixpkgs.nixlore.dev>
References: <33704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33704#issuecomment-356660408
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the completion script being named `task.sh` and not eg. `task.bash`, which means that bash-completion lazy loading doesn't work (https://github.com/scop/bash-completion/blob/master/bash_completion#L2032). https://github.com/NixOS/nixpkgs/pull/32539 introduced proper lazy loading completion scripts, instead of loading it all on startup.

So a simple fix would be to rename the symlink to `task.bash` here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/taskwarrior/default.nix#L20

Somewhat off-topic, does auto-completion work for packages gotten through `nix-shell` (`XDG_DATA_DIRS` isn't changed when I'm doing it at least)?
