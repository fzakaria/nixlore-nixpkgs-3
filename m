From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic ZFS tests
Date: Tue, 14 Nov 2017 18:57:04 +0000
Message-ID: <31618.c344360837@nixpkgs.nixlore.dev>
In-Reply-To: <31618@nixpkgs.nixlore.dev>
References: <31618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31618#issuecomment-344360837
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a test that ran `ztest`, too:

```
    # we don't directly create a zfs filesystem here we create a ext3 
    # filesystem and the the zfs unit tests use it.. 
    $machine->succeed("mkfs.ext3 -L ztest /dev/vdb"); 
    $machine->succeed("mkdir /ztest"); 
    $machine->succeed("mount LABEL=ztest /ztest"); 
    $machine->succeed("modprobe zfs");  
    $machine->succeed("echo Running ZFS unit tests, this may take a while..."); 
    $machine->succeed("ztest -f /ztest -T 120 -t1 -VVV");  # single threaded 
    $machine->succeed("ztest -f /ztest -T 120 -VVV");  # multi threaded 
```
