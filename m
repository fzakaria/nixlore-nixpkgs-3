From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newgrp in nix-shell gives "setgid: Operation not permitted"
Date: Wed, 09 Nov 2016 18:28:00 +0000
Message-ID: <20262.c259487505@nixpkgs.nixlore.dev>
In-Reply-To: <20262@nixpkgs.nixlore.dev>
References: <20262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20262#issuecomment-259487505
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More debugging info

The newgrp outside of the shell uses a setuid-wrapper

```
ryantm@home1 ~ (master)$ which newgrp                                                                                                                                                                                                                                               
/var/setuid-wrappers/newgrp                                                                                                                                                                                                                                                         
ryantm@home1 ~ (master)$ nix-shell --pure -p shadow libcap which --command "which newgrp"                                                                                                                                                                                           
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring                                                                                                                                                                
/nix/store/nzx36nwgdy04gwrlfqmrml0w2gh05vnh-shadow-4.2.1/bin/newgrp                                                                                                                                                                                                                 
```

The capabilities look the same:

```
ryantm@home1 ~ (master)$ capsh --print                                                                                                                                                                                                                                              
Current: =                                                                                                                                                                                                                                                                          
Bounding set =cap_chown,cap_dac_override,cap_dac_read_search,cap_fowner,cap_fsetid,cap_kill,cap_setgid,cap_setuid,cap_setpcap,cap_linux_immutable,cap_net_bind_service,cap_net_broadcast,cap_net_admin,cap_net_raw,cap_ipc_lock,cap_ipc_owner,cap_sys_module,cap_sys_rawio,cap_sys_\
chroot,cap_sys_ptrace,cap_sys_pacct,cap_sys_admin,cap_sys_boot,cap_sys_nice,cap_sys_resource,cap_sys_time,cap_sys_tty_config,cap_mknod,cap_lease,cap_audit_write,cap_audit_control,cap_setfcap,cap_mac_override,cap_mac_admin,cap_syslog,cap_wake_alarm,cap_block_suspend,cap_audit\
_read                                                                                                                                                                                                                                                                               
Securebits: 00/0x0/1'b0                                                                                                                                                                                                                                                             
 secure-noroot: no (unlocked)                                                                                                                                                                                                                                                       
 secure-no-suid-fixup: no (unlocked)                                                                                                                                                                                                                                                
 secure-keep-caps: no (unlocked)                                                                                                                                                                                                                                                    
uid=1000(ryantm)                                                                                                                                                                                                                                                                    
gid=100(users)                                                                                                                                                                                                                                                                      
groups=1(wheel),57(networkmanager),100(users)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
ryantm@home1 ~ (master)$ nix-shell --pure -p shadow libcap which --command "capsh --print"                                                                                                                                                                                          
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring                                                                                                                                                                
Current: =                                                                                                                                                                                                                                                                          
Bounding set =cap_chown,cap_dac_override,cap_dac_read_search,cap_fowner,cap_fsetid,cap_kill,cap_setgid,cap_setuid,cap_setpcap,cap_linux_immutable,cap_net_bind_service,cap_net_broadcast,cap_net_admin,cap_net_raw,cap_ipc_lock,cap_ipc_owner,cap_sys_module,cap_sys_rawio,cap_sys_\
chroot,cap_sys_ptrace,cap_sys_pacct,cap_sys_admin,cap_sys_boot,cap_sys_nice,cap_sys_resource,cap_sys_time,cap_sys_tty_config,cap_mknod,cap_lease,cap_audit_write,cap_audit_control,cap_setfcap,cap_mac_override,cap_mac_admin,cap_syslog,cap_wake_alarm,cap_block_suspend,cap_audit\
_read                                                                                                                                                                                                                                                                               
Securebits: 00/0x0/1'b0                                                                                                                                                                                                                                                             
 secure-noroot: no (unlocked)                                                                                                                                                                                                                                                       
 secure-no-suid-fixup: no (unlocked)                                                                                                                                                                                                                                                
 secure-keep-caps: no (unlocked)                                                                                                                                                                                                                                                    
uid=1000(ryantm)                                                                                                                                                                                                                                                                    
gid=100(users)                                                                                                                                                                                                                                                                      
groups=1(wheel),57(networkmanager),100(users)   
```
