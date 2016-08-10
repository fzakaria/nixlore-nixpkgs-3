From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: propagate libuuid
Date: Wed, 10 Aug 2016 21:07:06 +0000
Message-ID: <17640.c239004639@nixpkgs.nixlore.dev>
In-Reply-To: <17640@nixpkgs.nixlore.dev>
References: <17640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17640#issuecomment-239004639
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not enough to fix ceph, though:

```
configure:23050: checking xfs/xfs.h usability
configure:23050: gcc -c -g -O2  conftest.c >&5
In file included from /nix/store/3x6kwihgp614d64sknpmspb3b0vr49x6-xfsprogs-4.5.0-dev/include/xfs/xfs.h:37:0,
                 from conftest.c:87:
/nix/store/3x6kwihgp614d64sknpmspb3b0vr49x6-xfsprogs-4.5.0-dev/include/xfs/linux.h:145:9: error: unknown type name 'off64_t'
 typedef off64_t  xfs_off_t;
```
