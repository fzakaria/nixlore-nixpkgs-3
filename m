From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remounting ZFS read-only returns exit status 128
Date: Sun, 17 Apr 2016 19:22:57 +0000
Message-ID: <14783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14783
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mount -o ro,remount /nix/store/`
returns
`filesystem 'zpool/root/nixos' is already mounted` with exit status 128. 

16.03.581.e409886 (Emu)
"16.03.581.e409886"

Expected result: 
No output on stderr or stdout, `/nix/stor`e mounted as `ro` (in `mount` output) and an exit status of 0.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14783
