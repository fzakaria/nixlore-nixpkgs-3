From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS calls rm with wrong path
Date: Thu, 04 Jun 2015 12:41:20 +0000
Message-ID: <8171.c108877252@nixpkgs.nixlore.dev>
In-Reply-To: <8171@nixpkgs.nixlore.dev>
References: <8171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8171#issuecomment-108877252
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this seems to come from `zfs-share.service`. This file, which is included in the ZFS sources, contains the following:

```
[Service]
Type=oneshot
RemainAfterExit=yes
ExecStartPre=-@bindir@/rm /etc/dfs/sharetab
ExecStart=@sbindir@/zfs share -a
```

I guess the problem is that `@bindir@` is pointing to ZFS's bin directory.
I really have to leave my computer right now, but I will try to fix this in a few hours when I come back.
