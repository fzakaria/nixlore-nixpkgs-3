From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bfq and blk-mq on kernel 4.15.x is broken - upstream issue
Date: Fri, 16 Feb 2018 02:53:07 +0000
Message-ID: <35025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35025
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using the ```bfq``` scheduler with ```blk-mq``` on kernel 4.15.x will kill all IO to the device when writing out changes to the partition table (and possibly other actions).

This is a known upstream issue but I'm documenting it here so others can find it too and don't end up wasting time the way I did...

https://lkml.org/lkml/2017/12/1/149

**Workaround:** use the ```mq-deadline``` scheduler instead.

### Steps to reproduce

1. Enable blk-mq
```nix 
{
  boot.kernelParams = [
    "scsi_mod.use_blk_mq=1"
    "dm_mod.use_blk_mq=1"
  ];
}
```

2. Enable bfq

``` nix
{
  services.udev.extraRules = ''
    ACTION=="add|change", KERNEL=="[sv]d[a-z]", ATTR{queue/rotational}=="1", ATTR{queue/scheduler}="bfq"
    ACTION=="add|change", KERNEL=="[sv]d[a-z]", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="bfq"
  '';
}
```

3. Insert usb stick

4. Use gdisk to make a change to the partition table of the usb stick

5. Write the changes

6. Observe a hang


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.3, NixOS, 18.03.git.d295f0bec27M (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - channels(peter): `""`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35025
