From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfs mount fails when using ipfs service
Date: Wed, 30 Aug 2017 02:35:26 +0000
Message-ID: <28725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28725
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when i try addding the option --mount or calling ipfs mount on my ipfs service. I get the following error
```
Aug 29 22:31:00 marvin ipfs[15896]: 22:31:00.260 ERROR       node: error mounting: fusermount: exec: "fusermount": executable file not found in $PATH mount_unix.go:97
Aug 29 22:31:00 marvin ipfs[15896]: 22:31:00.260 ERROR       node: error mounting: fusermount: exec: "fusermount": executable file not found in $PATH mount_unix.go:101
```
I think it is just the matter of adding fuse package to the path.

### Steps to reproduce
pass ipfs mount over cli with the service as the config or add the extraFlags "--mount"

## Technical details
```
#  nixos-version ; nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion ; grep build-use-sandbox /etc/nix/nix.conf 
17.03.1769.da2159dafb (Gorilla)
"17.03.1769.da2159dafb"
build-use-sandbox = false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28725
