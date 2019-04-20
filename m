From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xbacklight reports "No outputs have backlight property"
Date: Sat, 20 Apr 2019 15:22:56 +0000
Message-ID: <59927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59927
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The xbacklight utility errors out on 19.03 with:

```
 $ xbacklight -set 800  
No outputs have backlight property
```
And if I specifically define the Monitor following error happens:
```
xbacklight -d eDP-1 -set 800                                                                   
RANDR Query Version returned error -1
```
I noticed that after upgrading to 19.03 my monitor device names changed from eDP1 to eDP-1 and so on. It probably has something to do with that.
I used the 5.0 Kernel and the 4.19.35-hardened Kernel both had the same issue.

On Debian there is anopen issue on that from 2016:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=833508

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.8, NixOS, 19.03.172286.8ea36d73256 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172286.8ea36d73256, nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59927
