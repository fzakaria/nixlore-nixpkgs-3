From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos installer relies on /dev/disk/by-partlabel but does not generate unique id
Date: Fri, 15 Dec 2017 09:52:16 +0000
Message-ID: <32706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32706
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Issue accured when 2 partitions with the same partlabel were available during the installation of nixos.
Because nixos tries to mount its filesystem via /dev/disk/by-partlabel , the system crashed, beause the path to the kernel does not exist. 


### Steps to reproduce
- Create another partition with the nixos installation part label on the harddisk
- Try to boot nixos from usb stick

### Resolution
- Create a hash/uuid for the partlabel when generating the nixos installer image. That way, the issue would not occur.


## Technical details
- Not relevant for this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32706
