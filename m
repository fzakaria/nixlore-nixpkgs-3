From: "AionDev" <AionDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: what is the default password for nixos demo ?
Date: Mon, 25 Feb 2019 18:51:10 +0000
Message-ID: <56378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56378
X-GitHub-Login: AionDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm new to Linux ecosystem. I want to know the root password for the NixOs demo.
I tried `password`, `admin`, `1234`, i also let it blank as in ` ` or just `` and is not that.

### Steps to reproduce

Install nixos for virtual box. Open Konsole (terminal). 
```
[demo@nixos:/]$ cd /
[demo@nixos:/]$ ls
bin  boot  dev  etc  home  lost+found  mnt  nix  proc  root  run  sys  tmp  usr  var

[demo@nixos:/]$ cd boot
bash: cd: boot: Permission denied

[demo@nixos:/]$ sudo cd boot

We trust you have received the usual lecture from the local System
Administrator. It usually boils down to these three things:

    #1) Respect the privacy of others.
    #2) Think before you type.
    #3) With great power comes great responsibility.

[sudo] password for demo: 

```
so here i put what?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```

[demo@nixos:/]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (20.33 MiB download, 219.14 MiB unpacked):
  /nix/store/5c5vbvcybxllw3jdwzm1s0gx7j1464rc-binutils-wrapper-2.30
  /nix/store/5vyv136pqs75pj0b8vcpdyc03dmn9p0n-binutils-2.30
  /nix/store/8m2ld502dsx6rbsvv05597qzxha4cnc1-gnumake-4.2.1
  /nix/store/a2r3mx450ndsqiky685qp8d0ljsw0bx8-paxctl-0.9
  /nix/store/a6rf8a474z5y01w4ld2v54d24kyqcxag-stdenv-linux
  /nix/store/cy3x06bfplivhrvx6rf7vkszx81c09nn-gcc-wrapper-7.3.0
  /nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev
  /nix/store/ps577kng0c652r6c4xks9jv5mksdxgyp-patchelf-0.9
  /nix/store/vnqkf6mb6ja0lrfb9frvhnlr3pfs2sfr-expand-response-params
copying path '/nix/store/ial8a56ys2rswfq4j2abm3cl99li5b6p-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5vyv136pqs75pj0b8vcpdyc03dmn9p0n-binutils-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/vnqkf6mb6ja0lrfb9frvhnlr3pfs2sfr-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/8m2ld502dsx6rbsvv05597qzxha4cnc1-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5c5vbvcybxllw3jdwzm1s0gx7j1464rc-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/ps577kng0c652r6c4xks9jv5mksdxgyp-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/cy3x06bfplivhrvx6rf7vkszx81c09nn-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a2r3mx450ndsqiky685qp8d0ljsw0bx8-paxctl-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/a6rf8a474z5y01w4ld2v54d24kyqcxag-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.102, NixOS, 18.09.2243.63a09881b67 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2243.63a09881b67"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Says there i should have taken a lesson from system administrator. I didn't 😄 
Maybe this is super basic and I'm missing something. Sorry about that. And thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56378
