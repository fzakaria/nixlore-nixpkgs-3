From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Perl scripts are run as shell after kernel upgrade
Date: Wed, 13 Feb 2019 13:47:50 +0000
Message-ID: <55705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55705
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After update kernel from 4.14.98 to 99 and also from 4.19.20 to 21 some perl scripts started write " line xxx: use: command not found"


git checkout release18.09 to commit after kernel update
nixos-rebuild -I nixpkgs=/path/to/git/version switch
reboot into it
open konsole and type any unknown command (easiest)
or
try nixos-rebuild, it will fails too

Problem occur on this commit a260b5dbd5cf4bc4060778e09392b01af63c7699 or a0ba6c2182677529f7002ddb9be3134dd6a0215c

also it fails in hydra's build log at bottom:
https://hydra.nixos.org/build/88723261/nixlog/1


regads Petr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55705
