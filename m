From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Mon, 26 Mar 2018 22:43:43 +0000
Message-ID: <32279.c376335642@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-376335642
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or so I thought, but upon further attempts at a new install, it appears the same old problem is appearing for bcachefs.
`dmesg | grep bcachefs                                     `
`[ 1411.490679] bcachefs: bch2_fs_journal_init() `
`[ 1411.490684] bcachefs: bch2_fs_journal_init() ret 0`
`[ 1411.490685] bcachefs: bch2_fs_btree_cache_init() `
`[ 1411.490785] bcachefs: bch2_fs_btree_cache_init() ret 0`
`[ 1411.490786] bcachefs: bch2_fs_encryption_init() `
`[ 1411.542552] bcachefs (1808534f-da16-4882-ac6e-8d4925673f0e): error requesting encryption key: -126`
`[ 1411.542555] bcachefs: bch2_fs_encryption_init() ret -126`

All the needed keys ARE in the keyring
`keyctl list @u                                               `
`8 keys in keyring:`
`565092892: --alsw-v     0     0 logon: bcachefs:1808534f-da16-4882-ac6e-8d4925673f0e`
`1045826354: --alswrv     0     0 user: bcachefs:adfedea3-0f2a-41be-a692-44fdb47db68a`
`146276675: --alsw-v     0     0 logon: bcachefs:adfedea3-0f2a-41be-a692-44fdb47db68a`
`1072420447: --alswrv     0     0 user: bcachefs:d8ded406-2657-41fe-b07b-f4317a3b442c`
`194219927: --alsw-v     0     0 logon: bcachefs:d8ded406-2657-41fe-b07b-f4317a3b442c`
`351605712: --alswrv     0     0 user: bcachefs:eacfd316-7c70-4cf6-9352-1a7ee8a7e27e`
`369762748: --alsw-v     0     0 logon: bcachefs:eacfd316-7c70-4cf6-9352-1a7ee8a7e27e`
`835897310: --alswrv     0     0 user: bcachefs:1808534f-da16-4882-ac6e-8d4925673f0e`

I double checked, and I am in fact using systemd version 238.

I created the bcachefs partition with `mkfs.bcachefs --compression_type lz4 --encrypted -L root --discard -t 0 /dev/nvme0n1p4 < /root/crypto/root.key`
I unlocked it with `bcachefs unlock /dev/nvme0n1p4 < /root/crypto/root.key`
I attempted to mount it with `mount -t bcachefs /dev/nvme0n1p4 /mnt`
The error message I got was `mount: /mnt: mount(2) system call failed: Cannot allocate memory.`
I do have a separate dmcrypt partition open, but I tested this without it open and the same problem exists.
