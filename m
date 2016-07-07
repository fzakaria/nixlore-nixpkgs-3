From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ecryptfs: cannot see any files when mounting after upgrade
Date: Thu, 07 Jul 2016 00:18:01 +0000
Message-ID: <16766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16766
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading from 125ffff to 07139b8, I can no longer see any files when mounting my home with ecryptfs.

I get error `Wrong medium type` when trying to `ls` in my home.

`journalctl` contains these errors:

```
Jul 07 02:03:38 kernel: Error opening lower file for lower_dentry [0xffff880241e85480] and lower_mnt [0xffff88025380af20]; rc = [-124]
Jul 07 02:03:38 kernel: ecryptfs_open: Error attempting to initialize the lower file for the dentry with name [pulse]; rc = [-124]
```

Haven't yet had a chance to write a test and `git bisect`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16766
