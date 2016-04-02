From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 16.03 stage-1-init.sh should not be testing for `logCommands`
Date: Sat, 02 Apr 2016 02:17:57 +0000
Message-ID: <14386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14386
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When @edolstra merged my commit https://github.com/NixOS/nixpkgs/commit/deae4eff7b837a51699a10e499c3dc7311fd3ef1 he forgot to remove the `logCommands` conditional test in `stage-1-init.sh` when making the logging unconditional:

https://github.com/NixOS/nixpkgs/blob/838217332baed839667a99fd79323eff3099c849/nixos/modules/system/boot/stage-1-init.sh#L435-L441

Will submit a PR soon, but if someone wants to, they should remove the conditional test, and make that section unconditional.

Currently affects master and 16.03 branch.

However it hasn't caused any crashed at the moment, because I'm sure somebody would have noticed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14386
