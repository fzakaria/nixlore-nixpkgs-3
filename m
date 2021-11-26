From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia.nix provides wrong udev when nvidia is card1
Date: Fri, 26 Nov 2021 18:49:16 +0000
Message-ID: <87788.c980290034@nixpkgs.nixlore.dev>
In-Reply-To: <87788@nixpkgs.nixlore.dev>
References: <87788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87788#issuecomment-980290034
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think #128591 could be a related issue too.

Thanks for the ping.  On workstation with Nvidia cards (dual Xeon, dual Nvidia 1070s), I'm using the Nouveau driver, and have the following /dev entries:

```
$> ls /dev/|grep nv                                                        
crw-------   250,0 root    root    2021-11-24 19:34 nvme0
crw-------  10,144 root    root    2021-10-17 22:15 nvram
brw-rw----     3,0 root    disk    2021-11-24 19:34 nvme0n1
brw-rw----     3,1 root    disk    2021-11-24 19:34 nvme0n1p1
brw-rw----     3,2 root    disk    2021-11-24 19:34 nvme0n1p2

$> ls /dev/dri                                                             
Permissions    Size User Group  Date Modified    Name
drwxr-xr-x        - root root   2021-10-17 22:15 by-path/
crw-rw----@   226,0 root video  2021-11-24 19:34 card0
crw-rw----@   226,1 root video  2021-11-24 19:34 card1
crw-rw----@   226,2 root video  2021-11-24 19:34 card2
crw-rw-rw-  226,128 root render 2021-11-24 19:34 renderD128
crw-rw-rw-  226,129 root render 2021-11-24 19:34 renderD129
```

I'm not sure how to see what this looks like using the Nvidia driver, since it can't boot into a usable state.
