From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Tue, 13 Mar 2018 19:23:10 +0000
Message-ID: <36882.c372787999@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372787999
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: Force import should be the default, this PR gets closed, a new PR should adjust the options descriptions with info from this comment.

So I researched some more. What I got is:

- The only bad thing about force importing is when multiple computers try to use the same pool at the same time, something that almost never occurs.
- Force importing wouldn't be needed when pools get exported at shutdown, however that's not how export is supposed to be used. export should only be used when you know a different machine is going to use the zpool.
- The minor problem with exporting the pool on each shutdown is that you can't rollback to a txg (a zpool wide transaction rollback) anymore because these apparently get cleared on every export. This recovery however is only to be used as a last resort.

## Conclusions
- **It does not matter** that we force import. There are no problems with it in an estimated 99.999% of cases. In the 0.001% that would have problems with it, NixOS should be properly tested on such a system anyways to realize it wouldn't work and the options should need to be switched off.
- Not using force import by default would "break" installs when the user doesn't `zpool export` the root zpool for the installed system. Solvable by any of:
  - `zpool export`
  - Adding `zfs_force=1` to the command line in the bootloader
  - Reinstalling with `boot.zfs.forceImportRoot = true`
  - <s>Implementing units to export zpools automatically on shutdown</s> This doesn't apply in installers, they don't have the installed zpool in their config and the units won't be there.
- Not using force import by default would also break cases where a single pool is used by different systems (at different times). This is solvable by:
  - Implementing units to export zpools automatically on shutdown. Which however has the disadvantage of breaking txg rollback which might be useful for 0.001% of users at some point.

## Proposed actions
- The options `boot.zfs.forceImport{Root,All}` should keep a default of true.
- The **description of these options should be changed** to explain exactly in which cases force importing can cause problems, and in which cases _not_ force importing can cause problems. The options shouldn't contain a recommendation to turn them off, because there are arguably more cases where this can cause problems.

I did a lot of asking around the past 2 days, so I thought I'd write everything down I discovered for future reference here. If anybody got any more info on this please let me know. Thanks a lot to the people in #zfsonlinux which were really helpful.

**My proposal should probably be implemented in a separate PR, so I'll close this in a week or so.**
