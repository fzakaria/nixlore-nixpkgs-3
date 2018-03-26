From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liblapackWithAtlas test failing
Date: Mon, 26 Mar 2018 14:20:03 +0000
Message-ID: <37868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37868
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Commit 4c28d80be (updating atlas from 3.10.2 to 3.10.3) broke the liblapack build. See the hydra log [here](https://nix-cache.s3.amazonaws.com/log/pw9qkv099wynrzczkx8f9hl23psczlh0-liblapack-3.4.1.drv).

The default nixpkgs liblapack is currently at version 3.4.1, although 3.5.0 is also packaged. The newest upstream release is 3.8.0. Probably updating to 3.8.0 would fix the problem, but since there's probably a reason 3.4.1 was kept around I thought I'd ask here instead of updating it myself.

There is no maintainer listed, but @peti used to be listed as maintainer and @adnelson as well as @7c6f434c touched it a couple of times too.

### Steps to reproduce

Build `liblapack` (or equivalently `liblapackWithAtlas`) on current master.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37868
