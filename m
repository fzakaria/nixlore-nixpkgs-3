From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Mon, 15 Jun 2020 15:55:34 +0000
Message-ID: <67465.c644220211@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-644220211
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, in my case the mount point was ~/.mnt with permissions drwxr-xr-x. The parent directories, including /home, have the same permissions (with different ownership).

That's unusual; normally `/home/$USER` will have permissions of `700`, which would be consistent with my explanation.

You could try, for example, `sudo -u nixbld1 /bin/sh` and then `ls /home/$user/.mnt/nix/store` to see whether it's as straight-forward a permissions problem as I describe above, where the builder just doesn't have access to that filesystem path.

> How to explain that re-partitionning a flash drive seemed to have helped once? (Or maybe not...)

It's very possible there are multiple issues here as well with the same error.
We ended up isolating this one with `perf ftrace -G do_mount -- <command>` to get a little more information where in the kernel it was getting EACCES, so if you have a different cause than permissions, the output of that would be helpful for understanding it better!
