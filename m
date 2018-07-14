From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Sat, 14 Jul 2018 13:55:52 +0000
Message-ID: <43473.c405025256@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-405025256
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the filesystem is marked corrupted by this:
````
client1# [   13.115644] EXT4-fs error (device vda): ext4_has_uninit_itable:3111: comm mount: Inode table for bg 0 marked as needing zeroing
````

and if you Google the message it's introduced in the backport of this commit which is new in 4.14.55: https://www.spinics.net/lists/linux-ext4/msg61254.html

Either the original commit or its backport is broken. I guess it would be good to check the latest kernel if the problem happens there as well to figure out which.

It's worth noting that the error happens in stage-2, where the filesystem is only remounted, not mounted. (it's created and mounted in stage-1). So maybe the patch is broken only in the remount case (which would also explain why it was missed if the original patch itself is broken and the bug was not introduced in the 4.14 backport).
