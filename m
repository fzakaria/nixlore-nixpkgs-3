From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Zeek 3.0.2
Date: Mon, 02 Mar 2020 01:02:10 +0000
Message-ID: <81479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81479
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fixed issue by https://github.com/NixOS/nixpkgs/issues/79515
related to https://github.com/zeek/zeek/issues/804.

the Zeek script-loading mechanism and nix mechanism. Will not load which has same inode after second one .
```
 find /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1 -name __load__.zeek  | xargs ls -li|sort -n                 : 11:45:45 
                                                                                                                                         
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/files/x509/__l
oad__.zeek                                                                                                                               
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/frameworks/ana
lyzer/__load__.zeek                                                                                                                      
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/frameworks/dpd
/__load__.zeek                                                                                                                           
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/frameworks/rep
orter/__load__.zeek                                                                                                                      
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/frameworks/tun
nels/__load__.zeek                                                                                                                       
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/protocols/mysq
l/__load__.zeek                                                                                                                          
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/protocols/radi
us/__load__.zeek                                                                                                                         
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/protocols/snmp
/__load__.zeek                                                                                                                           
  1408368 -r--r--r-- 73 root root   13 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/policy/files/unifie
d2/__load__.zeek                                                                                                                         
  1408372 -r--r--r--  9 root root 1159 Dec 31  1969 /nix/store/jfn4qgjbcp3rcqa41q0v1b3b6m7wgy98-zeek-3.0.1/share/zeek/base/frameworks/clu
ster/__load__.zeek           
.....  
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81479
base-commit: 96b7367491c977be29e4e1c68f08707a8829ae7b
