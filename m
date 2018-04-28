From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Sat, 28 Apr 2018 10:37:28 +0000
Message-ID: <39225.c385164137@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-385164137
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it crashes in this function:
https://github.com/zfsonlinux/spl/blob/master/module/spl/spl-vnode.c#L599

that is called in:
https://github.com/zfsonlinux/zfs/blob/master/module/zfs/zfs_ioctl.c#L7053
