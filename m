From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra slaves disk full
Date: Fri, 15 Jul 2016 22:12:32 +0000
Message-ID: <16995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16995
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hydra slaves' disks are often full. This causes build failures and test failures which hold back releases and waste maintainer's time.

Opening this issue so that we can better understand the problem and hopefully resolve it.

Question: what is the process that clears up disk space on Hydra slaves? Is there a periodic GC job with `max-freed = max { 0, target free space - actual free space }` ? When does it run and how much space does it attempt to free?

Eventually the problem goes away, but I don't know if that's because someone with admin rights logged into the slave and runs some GC or whether the problem clears up automatically?

What is the right long term solution to this problem? Is it a matter of getting funds for more build resources? Is there some software that needs to be written? Is there a setting that can be changed?

https://hydra.nixos.org/build/37693558/nixlog/1#line-327

cc @edolstra @vcunat @domenkozar @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16995
