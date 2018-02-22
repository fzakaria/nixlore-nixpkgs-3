From: "eentzel" <eentzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox-cli refuses to sync
Date: Thu, 22 Feb 2018 01:09:31 +0000
Message-ID: <35303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35303
X-GitHub-Login: eentzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing dropbox-cli, the first run of `dropbox start` prompts to link my account, which I can do successfully (my nixos machine shows up at https://www.dropbox.com/account/security), but nothing ever gets synced. I created a `~/Dropbox/nixos.txt` file to test, but get this indefinitely:

```
$ dropbox status
Syncing "nixos.txt"
Uploading "nixos.txt"...
```

`dropboxd` doesn't appear to be running:

```
$ ps axu | grep [d]ropbox
eric      1308  0.0  0.2 157452  9396 ?        Ssl  17:56   0:00 /nix/store/q9bdfmijf1ad8gqwxiwck0im7adxm4ic-ruby-2.3.6/bin/ruby /nix/store/fy1k0jfnc9mxj97hggq6w3wak5s7zkjh-chroot-user /nix/store/f3h5q61jgn9jz8qlnnrksy7wbbkxr0h8-dropbox-init /home/eric
eric      1311  0.6  3.1 2163764 126196 ?      Sl   17:56   0:04 /home/eric/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/dropbox
```

## Technical details

```$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(eric): `""`
 - channels(root): `"nixos-17.09.2875.c2b668ee726"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35303
