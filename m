From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell-modules: split off nix-specific overrides and common ones
Date: Thu, 02 Feb 2017 16:22:27 +0000
Message-ID: <22378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22378
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the nix-specific overrides to be reused for other purposes,
with different haskell package sets, etc.

To verify that I didn't mess anything up, I ran the following command both before and after
making the changes:
```
$ nix-instantiate -A haskellPackages --arg config '{allowBroken = true; allowUnfree = true; }'
```
This produced the following diff:
```
2000c2000
< /nix/store/6vgdp0z0x0bv8kl8d2ka98wnyd84f72v-black-jewel-0.0.0.1.drv
---
> /nix/store/31bfq8pwh42jrlrhhxpr3w253n9i67ka-black-jewel-0.0.0.1.drv
3351c3351
< /nix/store/51606q0gdnmhnzm6m3mihn6apvgcg59i-download-0.3.2.5.drv
---
> /nix/store/9cb00p6a2ghljwpng2qi8g2ch6wflvhf-download-0.3.2.5.drv
4180c4180
< /nix/store/i6kvbsv51m1wmcpnaaqswxprrvpxzxbq-ghcjs-hplay-0.3.4.2.drv
---
> /nix/store/jig283apjpphhcin8hs8j363pbfpq22a-ghcjs-hplay-0.3.4.2.drv
4754c4754
< /nix/store/h125bwab6idwsg546jxkwvn7jvmi5yi1-hackage-sparks-0.5.1.drv
---
> /nix/store/awpxsbdhk7bpc529s84xqib628754van-hackage-sparks-0.5.1.drv
4756c4756
< /nix/store/bigrl8c1q8g69gmn3w9bcn3ysd3gim9h-hackage2hwn-0.5.1.drv
---
> /nix/store/88j55rmbws3dlkmbqkyrniab9xk2gj8j-hackage2hwn-0.5.1.drv
```
The changes are due to the fact that I added `download` to the list of packages
whose test suite requires networking access. All listed derivations depend on
`download`. Before merging this, I should split that change into a separate commit.

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22378
base-commit: ff8a21e03cfa4ec3c62ad4db1b63abd53046823a
