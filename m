From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Thu, 23 Jun 2016 23:17:16 +0000
Message-ID: <16460.c228213550@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-228213550
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config you posted boots in a vm for me. The problem sounds like it was in the state on your machine `/var` `/run`. You could try to move `/var`, do a nixos-install and if that solves the problem, recurse with `/var` subdirs, until the cuprit service is found.
Turning up systemd's log level might also help: https://freedesktop.org/wiki/Software/systemd/Debugging/
