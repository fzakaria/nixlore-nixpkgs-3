From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transient failure in nixos installer tests: swap.target unit fails to start
Date: Mon, 01 Dec 2014 11:09:37 +0000
Message-ID: <5193.c65050164@nixpkgs.nixlore.dev>
In-Reply-To: <5193@nixpkgs.nixlore.dev>
References: <5193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5193#issuecomment-65050164
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup.

```
machine# systemd[1]: Found device /dev/vda2.
machine# [    4.009341] systemd[1]: Found device /dev/ttyS0.
machine# [    4.036076] systemd[1]: Unit dev-vda2.swap entered failed state.
machine# [    4.042395] Adding 1048572k swap on /dev/vda2.  Priority:-1 extents:1 across:1048572k 
machine# [    4.050677] ip6_tables: (C) 2000-2006 Netfilter Core Team
machine# [    4.040329] systemd[1]: Found device /dev/disk/by-uuid/b0215697-759e-49d3-b722-ae33a4276b5f.
machine# [    4.061244] systemd[1]: Found device /dev/hvc0.
machine# [    4.073185] systemd[1]: Mounting /boot...
machine# [    4.089654] systemd[1]: Starting backdoor.service...
machine# [    4.101399] systemd[1]: Started backdoor.service.
machine# [    4.112665] systemd[1]: Activating swap Swap Partition...
machine# [    4.124547] systemd[1]: Activating swap /dev/disk/by-uuid/165fe56e-11b4-4da9-83d9-6ac54215d75b...
machine# [    4.135083] systemd[1]: dev-vda2.swap swap process exited, code=exited status=255
machine# [    4.147351] systemd[1]: Failed to activate swap Swap Partition.
```
