From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Sat, 16 Feb 2019 22:34:11 +0000
Message-ID: <33106.c464394218@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-464394218
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another update, I also seem to have a lot of chroots which aren't getting cleaned up:
```
$ tree -a /tmp/chrootenvSH7LXZ 
/tmp/chrootenvSH7LXZ
├── bin -> /nix/store/i86sk8q465m290nz6qrnwp7r7c5flgw6-test-fhs/bin
├── boot
├── dev
├── etc -> /nix/store/i86sk8q465m290nz6qrnwp7r7c5flgw6-test-fhs/etc
├── home
├── host
├── keybase
├── lib -> /nix/store/i86sk8q465m290nz6qrnwp7r7c5flgw6-test-fhs/lib
├── lib32 -> /nix/store/i86sk8q465m290nz6qrnwp7r7c5flgw6-test-fhs/lib32
├── lib64 -> /nix/store/i86sk8q465m290nz6qrnwp7r7c5flgw6-test-fhs/lib64
├── lost+found
├── mnt
├── nix
├── open-data
├── opt
├── proc
├── root
├── run
├── sbin -> /nix/store/i86sk8q465m290nz6qrnwp7r7c5flgw6-test-fhs/sbin
├── srv
├── sys
├── tmp
├── usr -> /nix/store/i86sk8q465m290nz6qrnwp7r7c5flgw6-test-fhs/usr
└── var
```
specifically:
```
$ find /tmp -maxdepth 1 -type d -name 'chrootenv*' | wc -l
13
```
only 2 are in the error state described in my previous comment while the rest are 'full' as above.

but i've been running this chroot app hundreds of times to try to hit this bug, so 13 not cleaned up is a small number.
