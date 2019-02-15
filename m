From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve perl shebang lines by switching to `use lib ...;`
Date: Fri, 15 Feb 2019 18:52:52 +0000
Message-ID: <55786.c464158966@nixpkgs.nixlore.dev>
In-Reply-To: <55786@nixpkgs.nixlore.dev>
References: <55786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55786#issuecomment-464158966
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, symlink to a directory of symlinks allows to open files via a single syscall, instead of unsuccesful `open` on a dozen locations. I would expect two symlinks lookups (at least with warm block-level caches) to be cheaper than an extra context switch.
