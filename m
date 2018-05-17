From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos activation: update-users-groups.pl memory leak
Date: Thu, 17 May 2018 06:29:58 +0000
Message-ID: <40632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40632
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Either nixos-rebuild switch or deploying via NixOps to an ARMv7 box causes more than 1.5Gb of memory usage.

This is associated with a perl script (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl) which should not use nearly this much memory.
```
# cat /proc/1916/cmdline                                         
/nix/store/fkxbypbcgk8h4hcqam2mbrbpilfvr5jd-perl-5.24.3/bin/perl-w-I/nix/store/hgakhmrdy2lkz98qh3l5f1gf1cxacjs8-perl-File-Slurp-9999.19/lib/perl5/site_perl-I/nix/store/h0cv6nc2s7swxp8ivnam30i9x1ng5vl7-p$
rl-JSON-2.90/lib/perl5/site_perl/nix/store/1hkp2n6hz3ybf2rvkjkwrzgbjkrrakzl-update-users-groups.pl/nix/store/wwbimry6b6wnvyfyfy3h80x3q6am27ry-users-groups.json                                            
# cat /proc/1916/status                                          
Name:   perl                                      
Umask:  0022                                      
State:  R (running)                               
Tgid:   1916                                      
Ngid:   0                                         
Pid:    1916                                      
PPid:   1910                                      
TracerPid:      0                                 
Uid:    0       0       0       0                 
Gid:    0       0       0       0                 
FDSize: 256                                       
Groups: 0                                         
NStgid: 1916                                      
NSpid:  1916                                      
NSpgid: 1379                                      
NSsid:  1379                                      
VmPeak:  1164280 kB                               
VmSize:  1164280 kB                               
VmLck:         0 kB                               
VmPin:         0 kB                               
VmHWM:   1141356 kB                               
VmRSS:   1141356 kB                               
RssAnon:         1137520 kB                       
RssFile:            3836 kB                       
RssShmem:              0 kB
VmData:  1156768 kB
VmStk:       136 kB
VmExe:         4 kB
VmLib:      4312 kB
VmPTE:      1128 kB
VmSwap:        0 kB
CoreDumping:    0
Threads:        1
SigQ:   0/15462
SigPnd: 0000000000000000
ShdPnd: 0000000000000000
SigBlk: 0000000000000000
SigIgn: 0000000000001080
SigCgt: 0000000180000000
CapInh: 0000000000000000
CapPrm: 0000003fffffffff
CapEff: 0000003fffffffff
CapBnd: 0000003fffffffff
CapAmb: 0000000000000000
NoNewPrivs:     0
Seccomp:        0
Cpus_allowed:   f
Cpus_allowed_list:      0-3
voluntary_ctxt_switches:        174
```


### Steps to reproduce
Have not yet minimized the problem.

## Technical details

 - system: `"armv7l-linux"`                        
 - host os: `Linux 4.15.12, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`                            
 - multi-user?: `yes`    
 - sandbox: `no`         
 - version: `nix-env (Nix) 2.0`                    
 - channels(root): `"nixos-18.09pre133621.56fb68dcef4"`                                               
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40632
