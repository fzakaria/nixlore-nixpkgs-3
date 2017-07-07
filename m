From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `tmpOnTmpfs` feature from #23912
Date: Fri, 07 Jul 2017 16:14:15 +0000
Message-ID: <27189.c313726269@nixpkgs.nixlore.dev>
In-Reply-To: <27189@nixpkgs.nixlore.dev>
References: <27189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27189#issuecomment-313726269
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few points:

* I don't really like overloading the type of options (i.e. `either bool string`). Why not just add a separate `size` option, like `boot.devShmSize`?

* We really should continue to use the upstream unit to prevent getting out of sync with systemd. The upstream unit also has several options omitted here (e.g. `Description`, `Conflicts`, `After`, etc.). It would be better to use systemd's override mechanisms, e.g.
```
systemd.mounts = [ { where = "tmp"; options = [...]; } ];
```
or even better
```
systemd.mounts."/tmp".options = [...];
```
but that will require changing `systemd.mounts` into an attrset, like `systemd.services`.
