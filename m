From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Thu, 25 Jul 2019 22:52:48 +0000
Message-ID: <65001.c515243204@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-515243204
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would start by trying to figure what exactly is failing. This is not apparent from the logs (the only things that jump out are `Failed to install release agent` and `tee: /proc/self/fd/10: No such device or address`). You may want to strace `systemd-nspawn` and its children.
