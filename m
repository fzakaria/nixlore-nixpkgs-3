From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Tue, 13 Mar 2018 08:12:42 +0000
Message-ID: <36882.c372581057@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372581057
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau I wasn't sure of when force importing was necessary myself, so I looked it up in the source code! The important bits of the force import condition is [here](https://github.com/zfsonlinux/zfs/blob/master/cmd/zpool/zpool_main.c#L2258-L2259), I quote:

```c
if (state != POOL_STATE_EXPORTED && hostid != get_system_hostid())
  return (B_TRUE);
```

So, the pool needs to *not* be exported and the hostid must not matching for a force import to be required. This means that assuming the previous system properly exported the pool it shouldn't occur.

Whether that's the case with NixOS I'll have to look into yet.
