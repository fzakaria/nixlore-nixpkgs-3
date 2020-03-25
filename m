From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use systemd-run instead of nsenter
Date: Wed, 25 Mar 2020 23:39:47 +0000
Message-ID: <67332.c604145869@nixpkgs.nixlore.dev>
In-Reply-To: <67332@nixpkgs.nixlore.dev>
References: <67332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67332#issuecomment-604145869
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @veprbl @arianvp @uvNikita this breaks the `container`-backend of `nixops` (and probably more): when deploying a container and running `switch-to-configuration` via `nixos-container run`, `systemd` will be reloaded (which seems to kill the `systemd-run` call) and causes a hanging command (at least when using `nixops`). I just confirmed locally that reverting this change fixes the issue.

Please also note that this isn't in the `nixos-19.09` tree although it's in the 19.09 milestone.

As this is an actual regression, I'd love to see this resolved before releasing 20.03 (cc @worldofpeace @disassembler). I can currently think of two solutions:

* Reverting the entire commit (at least for 20.03) and finding a better solution for 20.09
* Adding some kind of `--no-systemd` flag to `nixos-container run` which uses the old `nsenter` approach.

Any further ideas?
