From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/tests/installer: prevent race between parted and udev
Date: Fri, 21 Sep 2018 23:57:09 +0000
Message-ID: <47155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47155
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Our installer tests still suffer from non-deterministic failure on Hydra ([18.09](https://hydra.nixos.org/jobset/nixos/release-18.09/jobs-tab?filter=nixos.tests.installer) and [master](https://hydra.nixos.org/jobset/nixos/trunk-combined/jobs-tab?filter=nixos.tests.installer)), which often delays channels.

One typical symptom of non-deterministic failure seems to be this: 

*Successful example:*

```
machine: must succeed: parted --script /dev/vda -- mkpart primary linux-swap 1M 1024M
machine# [    9.146921]  vda:
machine: exit status 0
machine: must succeed: parted --script /dev/vda -- mkpart primary ext2 1024M -1s
machine: exit status 0
```

*Failed example:*

```
machine: must succeed: parted --script /dev/vda -- mkpart primary linux-swap 1M 1024M
machine# [   10.560431]  vda: vda1
machine# Error: Partition(s) 1 on /dev/vda have been written, but we have been unable to inform the kernel of the change, probably because it/they are in use.  As a result, the old partition(s) will remain in use.  You should reboot now before making further changes.
machine# [   10.572443]  vda: vda1
machine: exit status 1
machine: output: 
error: command `parted --script /dev/vda -- mkpart primary linux-swap 1M 1024M' did not succeed (exit code 1)
command `parted --script /dev/vda -- mkpart primary linux-swap 1M 1024M' did not succeed (exit code 1)
```

The failed example looks like `udev` recognizes the new partition before `parted` tries to tell the kernel about it.  I found some reports that confirm a race between `udev` and `parted`, [like this one](https://bugzilla.redhat.com/show_bug.cgi?id=1283112). This can happen between separate parted calls, so it is recommended to combine multiple parted commands into a single parted call to create the correct partition layout in one pass without udev interfering.

And that's what this PR does. The change itself is a series of trivial rewrites. 
It should eliminate this particular cause of non-deterministic failure (but probably there are others, so don't expect zero failures from now on :smile:).

Relevant for ZHF #45960, please backport to 18.09

~WIP because I still like to run all the tests locally once, which will take some time.~ done

###### Things done

- [x] run all installer tests locally

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47155
base-commit: 39817f728b1bb1e539daf2fe5c5b364523a04405
