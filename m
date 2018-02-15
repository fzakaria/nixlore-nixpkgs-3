From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.gnome-disk-utility unable to find parted
Date: Thu, 15 Feb 2018 12:40:20 +0000
Message-ID: <34999.c365915751@nixpkgs.nixlore.dev>
In-Reply-To: <34999@nixpkgs.nixlore.dev>
References: <34999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34999#issuecomment-365915751
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Disk Utility is just a frontend to `udisks2`. It could be fixed by patching the library but the version we have packaged is quite old and the new one uses [`libblockdev-part`](http://storaged.org/libblockdev/) instead of `parted`. Updating `pkgs/os-specific/linux/udisks/2-default.nix` should help.

Actually, there are some instances of `parted` calls, the following should fix them:

Running

```ShellSession
git clone git@github.com:storaged-project/udisks.git
cd udisks
for f in $(git grep -l 'parted --script'); do sed -i 's~parted --script~@parted@ --script~g' "$f"; done
for f in $(git grep -l '/sbin/mdadm'); do sed -i 's~/sbin/mdadm~@mdadm@~g' "$f"; done
for f in $(git grep -l '/sbin/blkid'); do sed -i 's~/sbin/blkid~@blkid@~g' "$f"; done
sed -i 's~/bin/sh~@sh@~g' data/80-udisks2.rules
for f in $(git grep -l '/bin/sed'); do sed -i 's~/bin/sed~@sed@~g' "$f"; done
for f in $(git grep -l '/bin/true'); do sed -i 's~/bin/true~@true@~g' "$f"; done
for f in $(git grep -l '/bin/sleep'); do sed -i 's~/bin/sleep~@sleep@~g' "$f"; done
for f in $(git grep -l '/bin/false'); do sed -i 's~/bin/false~@false@~g' "$f"; done
git diff | filterdiff --strip=0 --clean > ~/Projects/nixpkgs/pkgs/os-specific/linux/udisks/fix-paths.patch
```

followed by adding the patch to the `udisks2` expression:

```nix
patches = [
  (substituteAll {
    src = ./fix-paths.patch;
    parted = "${parted}/bin/parted";
    mdadm = "${mdadm}/bin/mdadm";
    blkid = "${utillinux}/bin/blkid";
    sh = "${sh}/bin/sh";
    sed = "${gnused}/bin/sed";
    true = "${coreutils}/bin/true";
    sleep = "${coreutils}/bin/sleep";
    false = "${coreutils}/bin/false";
  })
];
```

Edit: There are actually more commands in [`src/udiskslinuxfsinfo.c`](https://github.com/storaged-project/udisks/blob/master/src/udiskslinuxfsinfo.c) – we will want to fix them all.
