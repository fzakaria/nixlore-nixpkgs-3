From: "username1001101" <username1001101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FacetimeHD Firmware: downloadable file not found
Date: Mon, 28 Oct 2019 12:19:47 +0000
Message-ID: <72162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72162
X-GitHub-Login: username1001101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With latest git master, facetimhd firmware tries to download a .dmg file that errors in 404

**To Reproduce**
```
  /nix/store/jp2p716z6qyhw4lz9hzy30sajnfvdr9d-initrd-linux-5.3.7.drvservice.drvrv                                                                                                                                                            
  /nix/store/l3qhlwds4rjk1mbpackpw5whv3c7iii2-xkb-validated.drvp.service.drvdrv                                                                                                                                                              
  /nix/store/p24zlyzgl9k6v94pyd8l1ckvrq6hp495-kernel-modules.drvtd-config-start.drv                                                                                                                                                          
  /nix/store/8zgh91pr9rwy99jli2zgl7mqfr8lrsmn-nixos-system-subi-20.03.git.443f1a4.drvdrv                                                                                                                                                     
building '/nix/store/8bvm7ff2ibcbs3hp1c93pl408qk0dks1-passwd.pam.drv'...                                                                                                                                                                     
building '/nix/store/qv586303q83ib2r6vkisjihanhk9575m-polkit-1.pam.drv'...                                                                                                                                                                   
building '/nix/store/r1jp63wl8pdc6jmqj781hfqcra6wlylj-runuser-l.pam.drv'...                                                                                                                                                                  
building '/nix/store/jr1mvdn4qmvfscals72vzcbv25c0dh64-samba.pam.drv'...                                                                                                                                                                      
building '/nix/store/5x6idcnladai8ahd0nyrzmqwg01i0dzq-screen.pam.drv'...                                                                                                                                                                     
building '/nix/store/39mp8fa6cmsw9c1v9y0dhjrwlspkf1fg-sddm-greeter.pam.drv'...                                                                                                                                                               
building '/nix/store/mfjzxzvyk4vvbv64j3xshbi5s46c3v01-sddm.pam.drv'...                                                                                                                                                                       
building '/nix/store/xrq0hzqx3z5na2zsqkbk1cay9ivl15b6-slim.pam.drv'...                                                                                                                                                                       
building '/nix/store/p4mxvlgm7pbbz1mjg138d3xy1j3xkhax-akonadi-search-19.08.2.drv'...                                                                                                                                                         
building '/nix/store/yrqfbjj8wn93vfzbkix5ncqkmy5aryil-chromium-unwrapped-78.0.3904.70.drv'...                                                                                                                                                
building '/nix/store/qllhs8zc3hz4jq7hi2fkxq266kvfmp4v-gst-plugins-bad-1.16.0.drv'...                                                                                                                                                         
building '/nix/store/x0ik25xary1dq9qislaz9mdmgvqqa63v-gst-plugins-bad-1.16.0.drv'...                                                                                                                                                         
building '/nix/store/8an8grksa94v5b9qsdmb1zz1hcf89i4y-khelpcenter-19.08.2.drv'...                                                                                                                                                            
building '/nix/store/xyv9hvf6y1ixzh5fblgzvdnca45idz1i-manual-olinkdb.drv'...                                                                                                                                                                 
building '/nix/store/p586hjbr3crbknqzp4riifai17kwgqr5-mpv-0.30.0.drv'...                                                                                                                                                                     
trying https://support.apple.com/downloads/DL1877/en_US/osxupd10.11.5.dmgrv'...                                                                                                                                                              
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0t                                                                                                                                                              
curl: (22) The requested URL returned error: 404 Not Foundpent    Left  Speed                                                                                                                                                                
error: cannot download osxupd10.11.5.dmg from any mirror                                                                                                                                                                                     
builder for '/nix/store/wcz77zs1siasl7r8ip2m4fb59r9420vz-osxupd10.11.5.dmg.drv' failed with exit code 1                                                                                                                                      
cannot build derivation '/nix/store/1bjfi7w0rb9m1rvzwxl6byg465n351bv-facetimehd-firmware-1.43_4.drv': 1 dependencies couldn't be built                                                                                                       
building '/nix/store/b2911b90c12k88a263ip07bf8adl89z0-pastesl-c133c02.drv'...                                                                                                                                                                
cannot build derivation '/nix/store/pg27ji07qfr1zhd6qy64f1igild1ma9l-firmware.drv': 1 dependencies couldn't be built                                                                                                                         
cannot build derivation '/nix/store/8zgh91pr9rwy99jli2zgl7mqfr8lrsmn-nixos-system-subi-20.03.git.443f1a4.drv': 1 dependencies couldn't be built                                                                                              
error: build of '/nix/store/8zgh91pr9rwy99jli2zgl7mqfr8lrsmn-nixos-system-subi-20.03.git.443f1a4.drv' failed
```


**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

root@subi:~/nixos-master# nix run nixpkgs.nix-info -c nix-info -m                                                                                                                                                                            
[9 copied (32.9 MiB), 7.8 MiB DL]
 - system: `"x86_64-linux"`                                                                                                                                                                                                                  
 - host os: `Linux 5.3.1, NixOS, 20.03.git.4c07c0f (Markhor)`                                                                                                                                                                                
 - multi-user?: `yes`                                                                                                                                                                                                                        
 - sandbox: `yes`                                                                                                                                                                                                                            
 - version: `nix-env (Nix) 2.3`                                                                                                                                                                                                              
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                                                                                                                                                                             
 - channels(root): `"nixos-20.03pre197483.2bd4f8023bf"`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72162
