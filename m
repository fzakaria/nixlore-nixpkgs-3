From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nsjail: 2.7 -> 2.8
Date: Fri, 23 Nov 2018 23:30:15 +0000
Message-ID: <50973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50973
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Changelog: https://github.com/google/nsjail/releases/tag/2.8

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```ini
$ ./result/bin/nsjail -Mo --chroot / -- /run/current-system/sw/bin/echo "ABC"
[2018-11-24T00:23:06+0100] Mode: STANDALONE_ONCE
[2018-11-24T00:23:06+0100] Jail parameters: hostname:'NSJAIL', chroot:'/', process:'/run/current-system/sw/bin/echo', bind:[::]:0, max_conns_per_ip:0, time_limit:0, personality:0, daemonize:false, clone_newnet:true, clone_newuser:true, clone_newns:true, clone_newpid:true, clone_newipc:true, clonew_newuts:true, clone_newcgroup:true, keep_caps:false, disable_no_new_privs:false, max_cpus:0
[2018-11-24T00:23:06+0100] Mount point: '/' -> '/' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE type:'' options:'' is_dir:true
[2018-11-24T00:23:06+0100] Mount point: '/proc' flags:MS_RDONLY type:'proc' options:'' is_dir:true
[2018-11-24T00:23:06+0100] Uid map: inside_uid:1000 outside_uid:1000 count:1 newuidmap:false
[2018-11-24T00:23:06+0100] Gid map: inside_gid:100 outside_gid:100 count:1 newgidmap:false
[2018-11-24T00:23:06+0100] Executing '/run/current-system/sw/bin/echo' for '[STANDALONE MODE]'
ABC
[2018-11-24T00:23:06+0100] PID: 3365 ([STANDALONE MODE]) exited with status: 0, (PIDs left: 0)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50973
base-commit: 5e159d463b641e8c66a8244030e5e33081a1907b
