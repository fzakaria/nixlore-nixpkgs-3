From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Sun, 11 Nov 2018 22:40:43 +0000
Message-ID: <48911.c437712065@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-437712065
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... as the build seems to have aborted in the middle of the install phase (so did borg, but earlier) without an (obvious) failure, I can currently think of two possibilities:

* there's an issue with `nix` itself (I don't know too much about the internals of it, so I'm absolutely **not** sure here, is there something suspicious in the logs of your `nix-daemon` e.g.?)

* we ran into a build timeout and the build has been terminated (I mostly build stuff on a server which runs mostly trivial stuff on it and is therefore (more or less) idle). According to commits like 83fd9785f65b8fd4cbaa146270f90b2a0d74b5f3 it should be possible to specify an elevated build timeout. Does anybody who could reproduce the issue during the install phase try if this helps?
