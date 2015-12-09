From: "apatil" <apatil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Additional purity patch needed in pptp package
Date: Wed, 09 Dec 2015 01:11:20 +0000
Message-ID: <11562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11562
X-GitHub-Login: apatil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch: https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/tools/networking/network-manager/pptp-purity.patch should also take care of this line in the `pptpsetup` shell script:

``` shell
anand@anand-mbp> grep which /home/anand/.nix-profile/sbin/pptpsetup                               
    my $command = q/strings `which pppd`|grep -i mppe|wc --lines/;
```

Currently, there's an error when I try to run pptpsetup:

``` shell
sh: which: command not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11562
