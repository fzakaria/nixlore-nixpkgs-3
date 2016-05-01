From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libocsync.so.0 not found after Owncloud client upgrade.
Date: Sun, 01 May 2016 08:22:20 +0000
Message-ID: <15130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15130
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After  upgrading the Owncloud client to 2.1.1, I'm can't launch it anymore. I updated the channel using `sudo nix-channel --update`, then reinstalled Owncloud. I did not upgrade my full NixOS (see system later on).

I get the following error:

```
owncloud: error while loading shared libraries: libocsync.so.0: cannot open shared object file: No such file or directory
```

I can see the file can be found in the `lib/owncloud` dir:

```
$ ls /nix/store/fpcmhd1incaj4bv6kih9d911z2vnlw8r-owncloud-client-2.1.1/lib/owncloud 
libocsync.so  libocsync.so.0  libocsync.so.2.1.1
```

(Poking the people that are in the history of the owncloud-client: @micxjo, @qknight, @arno01)
### Steps to reproduce
- Update channel
- Install the Owncloud-client 2.1.1
## Technical details
- System: NixOS 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre82105.7465bcd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15130
