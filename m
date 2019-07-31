From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Wed, 31 Jul 2019 21:49:07 +0000
Message-ID: <64594.c517035078@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#issuecomment-517035078
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once upon a time `mutableUsers = false` implied that you had to provide static ID assignments, but we got rid of that and switched to doing dynamic ID allocations via `update-users-groups.pl` (1a75958be52f5c2f062ace0935c1a2d43c8f7f55). The reasons were that

* Users shouldn't be required to manually manage ID assignments (just like you don't have to manage inode numbers).
* Static ID assignments are not compositional (there is no way to prevent out-of-tree NixOS modules from clashing with each other). 
* We have only one code path to handle the `mutableUsers = false` and `mutableUsers = true` cases.

So bringing back fully static generation feels a bit like a step back to me.
