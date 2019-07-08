From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/run:Added boot.runOnTmpfs option
Date: Mon, 08 Jul 2019 17:28:49 +0000
Message-ID: <64452.c509318871@nixpkgs.nixlore.dev>
In-Reply-To: <64452@nixpkgs.nixlore.dev>
References: <64452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64452#issuecomment-509318871
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/run` is already a tmpfs:

```
[grahamc@Petunia:~]$ mount | grep run
tmpfs on /run type tmpfs (rw,nosuid,nodev,size=4022636k,mode=755)
ramfs on /run/keys type ramfs (rw,nosuid,nodev,relatime,mode=750)
tmpfs on /run/wrappers type tmpfs (rw,nodev,relatime)
tmpfs on /run/user/1000 type tmpfs (rw,nosuid,nodev,relatime,size=1609052k,mode=700,uid=1000,gid=100)
```
