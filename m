From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBoxOVA does not work for more than 64gb baseImageSize
Date: Fri, 19 Apr 2019 04:38:52 +0000
Message-ID: <59867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59867
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The standard way to create a nixos virtual box .ova files (`config.system.build.virtualBoxOVA`) does not work if the `baseImageSize` is more than 64gb.


### Steps to reproduce
Specify baseImageSize more than 64gb 

    virtualbox = {
        baseImageSize = 65 * 1024; # in MiB
    }


## Technical details
The VM creation hangs with this output

    [ 3.565686] This architecture does not have kernel memory protection. 
    [ 3.595800] EXT4-fs (vda1): mounted filesystem with ordered data mode. Opts: 
    [ 6.028488] random: crng init done

This is the `strace` from `cptofs` which does 100% cpu usage and does not finish.

    timer_settime(0, 0, {it_interval={tv_sec=0, tv_nsec=0}, it_value={tv_sec=0, tv_nsec=9839123}}, NULL) = 0
    timer_settime(0, 0, {it_interval={tv_sec=0, tv_nsec=0}, it_value={tv_sec=0, tv_nsec=9764387}}, NULL) = 0

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 19.09pre171786.34aa254f9eb (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre171786.34aa254f9eb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59867
