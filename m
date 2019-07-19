From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker.nix: Add options for named volumes and networks
Date: Fri, 19 Jul 2019 11:42:53 +0000
Message-ID: <64580.c513198534@nixpkgs.nixlore.dev>
In-Reply-To: <64580@nixpkgs.nixlore.dev>
References: <64580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64580#issuecomment-513198534
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably incompatible with imperative creation of volumes and networks.

For compatibility, it's probably best to introduce something similar to `users.mutableUsers` so imperatively created volumes and networks aren't deleted unless mutability is explicitly disabled. If keeping track of which volumes and networks were created by nix is too much effort, it's possible to disable the volumes and networks options entirely when they're not explicitly enabled.

I think it's bad if whether the docker daemon comes up depends on whether applying these new options fails, but I also think user services may need to depend on these volumes and networks being created, so I agree that it's best if they're handled in a separate systemd unit.

> At least, turns out you can just use grep to do a set complement, which is nice.

There's `comm` in `coreutils` which was made for set complements.
