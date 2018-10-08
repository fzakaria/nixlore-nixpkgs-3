From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Mon, 08 Oct 2018 14:44:55 +0000
Message-ID: <48049.c427862958@nixpkgs.nixlore.dev>
In-Reply-To: <48049@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#issuecomment-427862958
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I try to make test like this : 
```
import ./make-test.nix ({ ... }:

{
  name = "roundcube";
  machine = { config, pkgs, ... }: {
    services.roundcube = {
      enable = true;
      listenAddress = "127.0.0.1";
      subDomain = "roundcube";
    };
  };

  testScript = ''
    $machine->start;
    $machine->waitForUnit("phpfpm-roundcube.service");
    $machine->succeed("curl -sSfL http://127.0.0.1:80/");
  '';
})
```

but I have a problem when I test it with ```` nix-build roundcube.nix ```` : 
````
machine# The file /dev/vda does not exist and no size was specified.
machine# waiting for device /dev/vda to appear...[    3.759705] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[    5.065448] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[    6.362673] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[    7.701075] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[    9.018160] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[   10.321447] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[   11.639259] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[   12.941977] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[   14.272200] random: lvm: uninitialized urandom read (4 bytes read)
machine# .[   14.887991] random: crng init done
machine# ...........
machine# Timed out waiting for device /dev/vda, trying to mount anyway.
machine# mounting /dev/vda on /...
machine# mount: mounting /dev/vda on /mnt-root/ failed: No such file or directory
machine# [   29.675011] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
machine# [   29.675011]
machine# [   29.677947] CPU: 0 PID: 1 Comm: init Not tainted 4.14.74 #1-NixOS
machine# [   29.679931] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.11.2-0-gf9626ccb91-prebuilt.qemu-project.org 04/01/2014
machine# [   29.683607] Call Trace:
machine# [   29.684734]  dump_stack+0x5c/0x85
machine# [   29.685843]  panic+0xd5/0x232
machine# [   29.686975]  do_exit+0xad0/0xad0
machine# [   29.688164]  ? handle_mm_fault+0xaa/0x1e0
machine# [   29.689399]  do_group_exit+0x3a/0xa0
machine# [   29.690484]  SyS_exit_group+0x10/0x10
machine# [   29.691608]  do_syscall_64+0x67/0x120
machine# [   29.692750]  entry_SYSCALL_64_after_hwframe+0x3d/0xa2
machine# [   29.694364] RIP: 0033:0x7f57ce27b676
machine# [   29.700126] RSP: 002b:00007fffcb0e01b8 EFLAGS: 00000202 ORIG_RAX: 00000000000000e7
machine# [   29.703028] RAX: ffffffffffffffda RBX: 0000000001d78704 RCX: 00007f57ce27b676
machine# [   29.705709] RDX: 0000000000000001 RSI: 000000000000003c RDI: 0000000000000001
machine# [   29.708000] RBP: 0000000000000001 R08: 00000000000000e7 R09: ffffffffffffff80
machine# [   29.710271] R10: 0000000000000000 R11: 0000000000000202 R12: 00007fffcb0e0548
machine# [   29.712538] R13: 00007fffcb0e0540 R14: 0000000000000000 R15: 0000000000000000
machine# [   29.714982] Kernel Offset: 0xe800000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
machine# [   29.718431] Rebooting in 1 seconds..
vde_switch: EOF data port: Interrupted system call
error: the VM quit before connecting
the VM quit before connecting
cleaning up
killing machine (pid 8089)
vde_switch: EOF on stdin, cleaning up and exiting
builder for '/nix/store/a16cp2x7pwambkzmvch020qmnlmqk775-vm-test-run-roundcube.drv' failed with exit code 255
error: build of '/nix/store/a16cp2x7pwambkzmvch020qmnlmqk775-vm-test-run-roundcube.drv' failed
````

Maybe can you help me ?
Regards
