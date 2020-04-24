From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash segfaults on 20.03 when entering nix-shell using buildFHSUserEnv and 19.09 nixpkgs
Date: Fri, 24 Apr 2020 23:30:41 +0000
Message-ID: <85972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85972
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I get a segfault when entering a buildFHSUserEnv shell on 20.03 that did not occur on 19.09, but only when building the shell using <= 19.09 nixpkgs.

**To Reproduce**

Use this default.nix, which is a hack I used to pass arguments to a script running under a nix-shell FHS env (`ARGS=/path/to/script nix-shell` ends up executing `${pkgs.bash}/bin/bash -c 'exec "$SHELL" $ARGS'`)
```nix
{ nixpkgsSource ? (builtins.fetchTarball {
    name = "nixpkgs-19.09";
    url = https://github.com/nixos/nixpkgs/archive/19.09.tar.gz;
    sha256 = "0mhqhq21y5vrr1f30qd2bvydv4bbbslvyzclhw0kdxmkgg3z4c92";
  }),
  pkgs ? (import nixpkgsSource {})
}:

with pkgs;

(buildFHSUserEnv {
  name = "nix-shell-bug";
  targetPkgs = pkgs: [
    bash
  ];

  runScript = "${bash}/bin/sh -c 'args=\"$ARGS\"; unset ARGS; echo $SHELL; echo ${bash}/bin/sh; exec \"$SHELL\" $args'";
}).env
```
When running nix-shell, this happens:
```
$ nix-shell
/nix/store/w0fp3sgvgs59cvbb14lsa1qmsgy9gbbp-bash-interactive-4.4-p23/bin/bash
/nix/store/ily14d68xl11cnbbkf9svwnzwsrrnzah-bash-4.4-p23/bin/sh
[1]    16533 segmentation fault (core dumped)  nix-shell
```
Looking in dmesg, seems like the segfault is in libc at an offset of +0xc4e (0x7fbd62c3bc4e - 0x7fbd62c3b000). r2 says that no function is at this address?
```
[  914.364263] traps: bash[16847] general protection fault ip:7fbd62c3bc4e sp:7fff49b41b20 error:0 in libc-2.27.so[7fbd62c3b000+13d000]
```
Looking closer with readelf, bash-interactive and bash use two different libc versions:
```
/nix/store/w0fp3sgvgs59cvbb14lsa1qmsgy9gbbp-bash-interactive-4.4-p23/bin/bash -> /nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libc-2.30.so
/nix/store/ily14d68xl11cnbbkf9svwnzwsrrnzah-bash-4.4-p23/bin/sh -> /nix/store/kksyrix1bpklvgkmvngcv0q9nh8hn2fl-glibc-2.27/lib/libc-2.27.so
```
If I replace `exec $SHELL` with `exec ${pkgs.bash}/bin/sh` (which appears to be bash-interactive), everything works fine. Alternatively, if I switch my system to the latest 19.09, everything works too.

Is it possible that $SHELL is wrong somehow?

**Expected behavior**

No segfault occurs, as was the case in 19.09.

**Notify maintainers**

I think I see @andersk and @abbradar on there? I'm not sure if this is a bug in nix-shell or buildFHSUserEnv, though.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.03.1445.95b9c99f6d0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1445.95b9c99f6d0, unstable-20.09pre222244.22a3bf9fb9e"`
 - channels(mjones): `"unstable-20.09pre222138.b3c3a0bd183"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85972
