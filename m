From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNUTls not building
Date: Mon, 18 Jun 2018 08:20:28 +0000
Message-ID: <42092.c397977558@nixpkgs.nixlore.dev>
In-Reply-To: <42092@nixpkgs.nixlore.dev>
References: <42092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42092#issuecomment-397977558
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still in kexec environement:

```
[root@kexec:~]# nix-channel --add https://nixos.org/channels/nixos-unstable-small nixos                                                                                                                                                      


[root@kexec:~]# nix-channel --list                                                                                                                                                                                                           
nixos https://nixos.org/channels/nixos-unstable-small                                                                                                                                                                                        


[root@kexec:~]# nixos-install                                                                                                                                                                                                                
building the configuration in /mnt/etc/nixos/configuration.nix...                                                                                                                                                                            
builder for '/nix/store/s3g7f46zhf8y6g0k75b21w7qvxk7nv0s-gnutls-3.6.1.drv' failed with exit code 2; last 10 log lines:                                                                                                                       
  See fuzz/test-suite.log                                                                                                                                                                                                                    
  Please report to bugs@gnutls.org                                                                                                                                                                                                           
  ============================================================================                                                                                                                                                               
  make[3]: *** [Makefile:2048: test-suite.log] Error 1                                                                                                                                                                                       
  make[3]: Leaving directory '/build/gnutls-3.6.1/fuzz'                                                                                                                                                                                      
  make[2]: *** [Makefile:2156: check-TESTS] Error 2                                                                                                                                                                                          
  make[2]: Leaving directory '/build/gnutls-3.6.1/fuzz'                                                                                                                                                                                      
  make[1]: *** [Makefile:2356: check-am] Error 2                                                                                                                                                                                             
  make[1]: Leaving directory '/build/gnutls-3.6.1/fuzz'                                                                                                                                                                                      
  make: *** [Makefile:1461: check-recursive] Error 1                                                                                                                                                                                         
cannot build derivation '/nix/store/idi5s6v9fdc94rq6p640mz78gxccazsl-libmicrohttpd-0.9.58.drv': 1 dependencies couldn't be built                                                                                                             
cannot build derivation '/nix/store/4hc96wfjnrbji219hhfjg0qiwlms03mp-systemd-237.drv': 1 dependencies couldn't be built                                                                                                                      
cannot build derivation '/nix/store/vzl9ba74ppjhwcg4dylljg234qa9pfl4-dbus-1.10.24.drv': 1 dependencies couldn't be built                                                                                                                     
cannot build derivation '/nix/store/7nsk49538lb8xf715h2986g81w2hvfgc-dhcpcd.exit-hook.drv': 1 dependencies couldn't be built                                                                                                                 
cannot build derivation '/nix/store/kybhhq1cdxvvcik7snj7v2wdl49h570z-etc-nixos.conf.drv': 1 dependencies couldn't be built                                                                                                                   
cannot build derivation '/nix/store/lwrfsaw1z892lc9xbsgla8rk1krzfplg-etc-resolvconf.conf.drv': 1 dependencies couldn't be built                                                                                                              
cannot build derivation '/nix/store/1lvwdp6jyss1ci9a0img1y08rmgskwnd-extra-utils.drv': 1 dependencies couldn't be built                                                                                                                      
cannot build derivation '/nix/store/jnvpx9ydvwi0mnibvy50agnnja6ndn2h-hwdb.bin.drv': 1 dependencies couldn't be built                                                                                                                         
cannot build derivation '/nix/store/s1arjxrg6prayzn83wjm8lxwywzgipv1-login.pam.drv': 1 dependencies couldn't be built                                                                                                                        
cannot build derivation '/nix/store/xdgjkd9xa1v2c4mnaac07nz3qsgxd2ac-sshd.pam.drv': 1 dependencies couldn't be built                                                                                                                         
cannot build derivation '/nix/store/bjl911fm3jpinl53jc7hlvj3r6g2jdcl-system-path.drv': 1 dependencies couldn't be built                                                                                                                      
cannot build derivation '/nix/store/f1mv92lxnddk1g3x1j402ysspk1y2jrk-system-units.drv': 1 dependencies couldn't be built                                                                                                                     
cannot build derivation '/nix/store/xkn4dpiqp713fcpvcj75clgzpfv9x3jj-systemd-user.pam.drv': 1 dependencies couldn't be built                                                                                                                 
cannot build derivation '/nix/store/0zsk98c6csxkaskidngvxf7hiszzc3ih-udev-rules.drv': 1 dependencies couldn't be built                                                                                                                       
cannot build derivation '/nix/store/9irnkf49xv8h5ds5vpgfkbyxlszn7mp0-udev-rules.drv': 1 dependencies couldn't be built                                                                                                                       
cannot build derivation '/nix/store/qvv1aslarymjnmvp1wbyisgsmbpfmbc1-udisks-2.1.6.drv': 1 dependencies couldn't be built                                                                                                                     
cannot build derivation '/nix/store/pnd86cccgrpcnh7983abc36aj4i6jxhz-user-units.drv': 1 dependencies couldn't be built                                                                                                                       
cannot build derivation '/nix/store/4h64fn01nz26f9pha47229qpdwcd7cq1-util-linux-2.31.1.drv': 1 dependencies couldn't be built                                                                                                                
cannot build derivation '/nix/store/wjpxg2k6ps4m781qv0lqigj6zbnl41y8-nixos-system-freshNixos-18.09pre131017.eae4965117a.drv': 1 dependencies couldn't be built                                                                               
[1 built (1 failed), 0.0 MiB DL]                                                                                                                                                                                                             
error: build of '/nix/store/wjpxg2k6ps4m781qv0lqigj6zbnl41y8-nixos-system-freshNixos-18.09pre131017.eae4965117a.drv' failed    
```
