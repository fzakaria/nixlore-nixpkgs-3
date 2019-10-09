From: "username1001101" <username1001101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl5.30.0-Gtk2-1 fails to build
Date: Wed, 09 Oct 2019 04:05:54 +0000
Message-ID: <70829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70829
X-GitHub-Login: username1001101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
Test Summary Report                                                                                                                                                                       
-------------------                                                                                                                                                                       
t/GdkPixbuf.t                    (Wstat: 256 Tests: 112 Failed: 1)                                                                                                                        
  Failed test:  44                                                                                                                                                                        
  Non-zero exit status: 1                                                                                                                                                                 
Files=228, Tests=1094, 65 wallclock secs ( 0.87 usr  0.30 sys + 32.58 cusr 22.25 csys = 56.00 CPU)                                                                                        
Result: FAIL                                                                                                                                                                              
Failed 1/228 test programs. 1/1094 subtests failed.                                                                                                                                       
make: *** [Makefile:3704: test_dynamic] Error 255                                                                                                                                         
builder for '/nix/store/b5lr3y61mcwgsycdrfav9hd59psmclkq-perl5.30.0-Gtk2-1.24992.drv' failed with exit code 2                                                                             
cannot build derivation '/nix/store/8pjhy6cmv29p2nm2jwwncld0cck0ygmz-pcsc-tools-1.5.4.drv': 1 dependencies couldn't be built                                                              
cannot build derivation '/nix/store/wvs1a0c915dx5lk73pwanw23v492vnc8-system-path.drv': 1 dependencies couldn't be built                                                                   
cannot build derivation '/nix/store/5by25115x5mrlm82wdvaaxlrdw75hqy3-nixos-system-subi-20.03.git.c67a7b0.drv': 1 dependencies couldn't be built                                           
error: build of '/nix/store/5by25115x5mrlm82wdvaaxlrdw75hqy3-nixos-system-subi-20.03.git.c67a7b0.drv' failed
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`                                                                                                                                                               
 - host os: `Linux 5.3.1, NixOS, 20.03pre194828.4c07c0fdf03 (Markhor)`                                                                                                                    
 - multi-user?: `yes`                                                                                                                                                                     
 - sandbox: `yes`                                                                                                                                                                         
 - version: `nix-env (Nix) 2.3`                                                                                                                                                           
 - channels(hyper): `"nixos-19.09pre185402.5eac339829b"`                                                                                                                                  
 - channels(root): `"nixos-20.03pre196308.a795e561f76"`                                                                                                                                   
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70829
