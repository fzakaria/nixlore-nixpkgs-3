From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Hydra] nixos tests often fails due to timeouts, blocking channel updates
Date: Mon, 14 Jan 2019 11:09:41 +0000
Message-ID: <53935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53935
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Issue description

There's been discussion around this issue various places, most notably https://github.com/NixOS/nixpkgs/issues/49384. But I thought it deserved it's own issue.

To [quote](https://github.com/NixOS/nixpkgs/issues/53869#issuecomment-453840625) @vcunat and summarize the problem operationally:
>  Without manual test restarts we probably can't keep up reasonable channel update frequency. On unstable it's common to have other regressions, too.

The installer tests seems to be affected the most, but various other tests also time out:

- [nixos-unstable](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents) 
- [release-18.09](https://hydra.nixos.org/job/nixos/release-18.09/tested#tabs-constituents)


#### Causes?

[Quoting](https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-443787690) @vcunat again for a likely cause:

> Lately I relatively often see transient nixos test errors from packet-epyc-1; I suspect it may get overloaded occasionally.
> 
> I can only guess why that happens. One possibility: some derivations don't use make -l$NIX_BUILD_CORES or similar – I find that very annoying locally, as I have a cheap 16-threaded desktop and 16*16 is way too much (--cores + --max-jobs).

That would explain why we're suddenly seeing this so much with the new epyc machine (which have a lot of cores).

#### Fixes?

There's been attempts to increase the timeout https://github.com/NixOS/nixpkgs/pull/49441 (reverted) and  #53828, without any immediate success. https://github.com/NixOS/nixpkgs/pull/53827 added time logging which could be useful for debugging.

An ad-hoc fix would be to automate the manual restarts (eg. if the `tested` job fails, restart it once). Though that's obviously not ideal.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53935
