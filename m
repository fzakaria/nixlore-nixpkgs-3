From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Mon, 29 May 2017 19:23:44 +0000
Message-ID: <26214.c304718685@nixpkgs.nixlore.dev>
In-Reply-To: <26214@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#issuecomment-304718685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `./nixos/maintainers/scripts/gce/create-gce.sh` to build a gce image fails with:

```
Adding rules for package /nix/store/p7sm83r55gj4bl55k4pz794dsg6mxrny-extra-udev-rules                                                  
Copying /nix/store/p7sm83r55gj4bl55k4pz794dsg6mxrny-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/llwyl34sl8ncrpxa7f3l49q8bhd98bns-udev-rules/99-local.rules                                                                                                  
Adding rules for package /nix/store/0pg85agkcjsz82b36kf4pzd87mm39iic-extra-hwdb-file                                                   
Checking that all programs called by relative paths in udev rules exist in /nix/store/rsilqxrxl6vcgd77ry4jd68a5jiwjnaw-systemd-232/lib/udev... OK                                                                                                                              
Checking that all programs called by absolute paths in udev rules exist... FAIL                                                        
/var/run/current-system/sw/bin/sh is called in udev rules but not installed by udev                                                    
building path(s) ‘/nix/store/708w74szmavanm8mg69wbyjzcgn2bjaq-initrd’                                                                  
building path(s) ‘/nix/store/nnq72hiq4kxryj9qi6izw1k2lz0c4csx-unit-google-startup-scripts.service’                                     
building path(s) ‘/nix/store/ic90njrpva2840xf3yjf2k3fayj4v038-unit-script’                                                             
building path(s) ‘/nix/store/ivv5qyznk4rc9k6qp1v3ii5qg50bbw9m-unit-script’                                                             
building path(s) ‘/nix/store/knq7r3b04lc6jq88gi92a47grxq3niaj-unit-script’                                                             
building path(s) ‘/nix/store/ckg4g12gsps10awy3g29mv1c3l654xhk-unit-serial-getty-hvc0.service-disabled’                                 
building path(s) ‘/nix/store/bbqib7f8j403ksr8fxpsg2simv7wv3l1-unit-serial-getty-ttyS0.service-disabled’                                
builder for ‘/nix/store/fafg91y4w6lm66jlq5r02q0ws8yiz3ay-udev-rules.drv’ failed with exit code 1                                       
cannot build derivation ‘/nix/store/1ga1lv36g7x9mfzwpam79499d511ylaa-etc.drv’: 1 dependencies couldn't be built                        
building path(s) ‘/nix/store/4cla2f0v95j02rw32abqib4j25vk7zzv-vm-run-stage2’                                                           
cannot build derivation ‘/nix/store/9r34z9lgrhxrqqdn7v4fcpbma89cym6l-nixos-system-unnamed-17.09.git.c1ef0ed.drv’: 1 dependencies couldn't be built                                                                                                                             
cannot build derivation ‘/nix/store/c8dxf2010n9hs45zzivkyc4qh4cxp9by-google-compute-image.drv’: 1 dependencies couldn't be built       
error: build of ‘/nix/store/c8dxf2010n9hs45zzivkyc4qh4cxp9by-google-compute-image.drv’ failed
```
