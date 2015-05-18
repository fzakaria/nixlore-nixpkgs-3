From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted root filesystem regression
Date: Mon, 18 May 2015 19:11:50 +0000
Message-ID: <7859.c103179162@nixpkgs.nixlore.dev>
In-Reply-To: <7859@nixpkgs.nixlore.dev>
References: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859#issuecomment-103179162
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason is a71f78a

`cryptsetup` with current nixos-unstable channel (f93a8ee) is broken:

```
$ dd if=/dev/zero of=/tmp/encrypted.img bs=50M count=1
1+0 records in
1+0 records out
52428800 bytes (52 MB) copied, 0.0385183 s, 1.4 GB/s

$ sudo cryptsetup -q luksFormat /tmp/encrypted.img 
Enter passphrase: 

$ nix-build -A cryptsetup
[...]
/nix/store/qcw7y4jdd5hcna0j5fjpw3w4q4w5ij15-cryptsetup-1.6.7

$ sudo /nix/store/qcw7y4jdd5hcna0j5fjpw3w4q4w5ij15-cryptsetup-1.6.7/bin/cryptsetup luksOpen /tmp/encrypted.img encrypted
Cannot initialize device-mapper. Is dm_mod kernel module loaded?
```

After reverting 0b3af3074ef66724c2083ae0e9c6a0a5567be67a and a71f78acf71b4063be1912b8655ce53acb48f24e

```
$ git revert 0b3af30

$ git revert a71f78a

$ nix-build -A cryptsetup
[...]                                   
/nix/store/84594719cqqz8fgb7y5sp1b8qmjaniy5-cryptsetup-1.6.7

$ sudo /nix/store/84594719cqqz8fgb7y5sp1b8qmjaniy5-cryptsetup-1.6.7/bin/cryptsetup luksOpen /tmp/encrypted.img encrypted
Enter passphrase for /tmp/encrypted.img:

$ file /dev/mapper/encrypted 
/dev/mapper/encrypted: symbolic link to `../dm-1'
```
