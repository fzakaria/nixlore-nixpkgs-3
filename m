From: "pandalec" <pandalec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luks encryption manual on homepage not correct
Date: Sun, 03 May 2020 08:33:58 +0000
Message-ID: <87153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87153
X-GitHub-Login: pandalec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!
I am currently trying to install NixOS on an encrypted SSD and I use the manual on the homepage:
https://nixos.org/nixos/manual/#sec-luks-file-systems

Problem is that if I follow the instructions on the homepage it won't work. Steps to produce:

1. Create Partitions with parted (in this case /dev/sda3)
2. Get UUID with `blkid | grep sda3`
3. `cryptsetup luksFormat /dev/disk/by-uuid/<UUID>`
4. YES and enter password twice
5. Now, UUID is missing and `cryptsetup luksOpen <UUID> crypted` wont work, `ls -al /dev/disk/by-uuid/` shows only swap and fat partitions

Using `/dev/disk/by-partuuid/` instead of `/dev/disk/by-uuid/` would work

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87153
