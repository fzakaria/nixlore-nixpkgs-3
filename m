From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 12:21:59 +0000
Message-ID: <13119.c186196353@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-186196353
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying arbitrary file paths for boot.initrd.logPath will need special documentation, as not all paths in initrd is going be remounted into the root filesystem. Only a few are:

```
mount --move /proc $targetRoot/proc
mount --move /sys $targetRoot/sys
mount --move /dev $targetRoot/dev
mount --move /run $targetRoot/run
```

So users do have a choice between `/run` or `/dev/kmsg`.

Going into `kmsg` is however tricky because of empty lines. Sometimes people might echo an empty line for spacing like `echo`. Removing newlines requires `sed`, and adding in `sed` is an extra dependency for stage 2. For stage 1, it will require a 2nd fifo pipe. When I tried to do this before this resulted in empty log file. As well. On the other hand, logging a file might be best to preserve the newlines. There's just a lot of complications for such flexibility.
