From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] zeek: fix zeekctl and add Zeek module to deploy it
Date: Fri, 01 May 2020 05:29:48 +0000
Message-ID: <86435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86435
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Regarding achievement by in  https://github.com/zeek/zeek/issues/939

- this PR will make NixOS have a powerful IDS that can be deployed with other Zeek's clusters in the distribution system.

-    I will PR the Zeek module for NixOS later.    this module does not suitable for NixOS ( I had worked well with the home-manager module it was here (https://github.com/hardenedlinux/debian-nix-manager/blob/master/modules/zeek.nix)
```
● zeek.service                                                                                                                           
   Loaded: loaded (/nix/store/mwa9sf33aj8l2pqy1m2ixf32qa471yk4-zeek.service/zeek.service; linked; vendor preset: enabled)                
   Active: active (running) since Fri 2020-05-01 02:02:08 EDT; 1s ago                                                                    
  Process: 1902 ExecStartPre=/nix/store/kgp3vq8l9yb8mzghbw83kyr3f26yqvsz-bash-4.4-p23/bin/bash /nix/store/0180i23kdirmvqcrqcdky57bqfygpv2
 Main PID: 2021 (sudo)                                                                                                                   
   CGroup: /user.slice/user-1000.slice/user@1000.service/zeek.service
           ├─2021 /usr/bin/sudo /nix/store/k8c2znch34li453kwf9zyqb81brblxvr-zeek-3.0.5/bin/zeekctl deploy
           ├─2047 /nix/store/l9in14pg5smp2gw1mys40zw0r8k8h7la-python-2.7.18/bin/python /nix/store/k8c2znch34li453kwf9zyqb81brblxvr-zeek-3
           ├─3269 sh
           ├─3587 /nix/store/l9in14pg5smp2gw1mys40zw0r8k8h7la-python-2.7.18/bin/python -c import zlib,base64; exec(zlib.decompress(base64
           ├─3644 /bin/sh -c
```
- Plugin
adding Kafka plugin of Zeek that able to integrate with Kafka Zookpeer and ELK.

- On Debian OS with nix
https://github.com/hardenedlinux/debian-nix-manager/tree/master/pkgs/zeek

![image](https://user-images.githubusercontent.com/21156405/80785666-e6354600-8b35-11ea-9069-0802af4e7846.png)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86435
base-commit: b3a2eaa74df41b9ed9b963227989de627fba319e
