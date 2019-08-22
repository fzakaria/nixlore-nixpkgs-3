From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BusyBox v1.30.1 failes to install/update on "nixos-rebuild switch --upgrade"
Date: Thu, 22 Aug 2019 12:14:09 +0000
Message-ID: <67247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67247
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can install/update busybox package on NixOs 19.03


### Steps to reproduce
In /etc/nixos/configuration.nix
define bysybox in users
packages = with pkgs; [


## Technical details
```sh
nixos-rebuild switch --upgrade                                                
unpacking channels...                         
building Nix...                                                                             
building the system configuration...
updating GRUB 2 menu...        
activating the configuration...                                                             
setting up /etc...                            
reloading user units for mudrii...            
stat: unrecognized option '--printf'
BusyBox v1.30.1 () multi-call binary.
                                              
Usage: stat [OPTIONS] FILE...                 
                                              
Display file (default) or filesystem status   
                                                                                            
        -c FMT  Use the specified format
        -f      Display filesystem status
        -L      Follow links                                                                        -t      Terse display
                                              
FMT sequences for files:                                                                    
 %a     Access rights in octal   
 %A     Access rights in human readable form                                                
 %b     Number of blocks allocated (see %B)
 %B     Size in bytes of each block reported by %b
 %d     Device number in decimal
 %D     Device number in hex            
 %f     Raw mode in hex                                                                     
 %F     File type                             
 %g     Group ID                              
 %G     Group name     
 %h     Number of hard links                  
 %i     Inode number                          
 %n     File name                             
 %N     File name, with -> TARGET if symlink  
 %o     I/O block size                                                                      
 %s     Total size in bytes                                                                 
 %t     Major device type in hex              
 %T     Minor device type in hex   
 %u     User ID                                                                             
 %U     User name
 %x     Time of last access         
 %X     Time of last access as seconds since Epoch
 %y     Time of last modification
 %Y     Time of last modification as seconds since Epoch
 %z     Time of last change                   
 %Z     Time of last change as seconds since Epoch
                                              
FMT sequences for file systems:         
 %a     Free blocks available to non-superuser 
 %b     Total data blocks   
 %c     Total file nodes     
 %d     Free file nodes                       
 %f     Free blocks                                                                         
 %i     File System ID in hex    
 %l     Maximum length of filenames                                                         
 %n     File name                             
 %s     Block size (for faster transfer)                                                    
 %S     Fundamental block size (for block counts)
 %t     Type in hex                           
 %T     Type in human readable form                                                         
WARNING: the per-user profile dir /nix/var/nix/profiles/per-user/mudrii should belong to use
r id 1000                                     
stat: unrecognized option '--printf'
BusyBox v1.30.1 () multi-call binary.
                                              
Usage: stat [OPTIONS] FILE...                 
                                              
Display file (default) or filesystem status   
                                                                                            
        -c FMT  Use the specified format
        -f      Display filesystem status
        -L      Follow links                                                                        -t      Terse display

  FMT sequences for files:                                                                    
 %a     Access rights in octal
 %A     Access rights in human readable form
 %b     Number of blocks allocated (see %B)
 %B     Size in bytes of each block reported by %b
 %d     Device number in decimal
 %D     Device number in hex
 %f     Raw mode in hex
 %F     File type
 %g     Group ID
 %G     Group name
 %h     Number of hard links
 %i     Inode number
 %n     File name
 %N     File name, with -> TARGET if symlink
 %o     I/O block size
 %s     Total size in bytes
 %t     Major device type in hex
 %T     Minor device type in hex
 %u     User ID
 %U     User name
 %x     Time of last access
 %X     Time of last access as seconds since Epoch
 %y     Time of last modification
 %Y     Time of last modification as seconds since Epoch
 %z     Time of last change
 %Z     Time of last change as seconds since Epoch

FMT sequences for file systems:
 %a     Free blocks available to non-superuser 
 %b     Total data blocks
 %c     Total file nodes
 %d     Free file nodes
 %f     Free blocks
 %i     File System ID in hex
 %l     Maximum length of filenames
 %n     File name
 %s     Block size (for faster transfer)
 %S     Fundamental block size (for block counts)
 %t     Type in hex
 %T     Type in human readable form
WARNING: the per-user gcroots dir /nix/var/nix/gcroots/per-user/mudrii should belong to user
 id 1000
stat: unrecognized option '--printf'
BusyBox v1.30.1 () multi-call binary.

Usage: stat [OPTIONS] FILE...

Display file (default) or filesystem status

        -c FMT  Use the specified format
        -f      Display filesystem status
        -L      Follow links
        -t      Terse display

 FMT sequences for files:
 %a     Access rights in octal
 %A     Access rights in human readable form
 %b     Number of blocks allocated (see %B)
 %B     Size in bytes of each block reported by %b
 %d     Device number in decimal
 %D     Device number in hex
 %f     Raw mode in hex
 %F     File type
 %g     Group ID
 %G     Group name
 %h     Number of hard links
 %i     Inode number
 %n     File name
 %N     File name, with -> TARGET if symlink
 %o     I/O block size
 %s     Total size in bytes
 %t     Major device type in hex
 %T     Minor device type in hex
 %u     User ID
 %U     User name
 %x     Time of last access
 %X     Time of last access as seconds since Epoch
 %y     Time of last modification
 %Y     Time of last modification as seconds since Epoch
 %z     Time of last change
 %Z     Time of last change as seconds since Epoch

FMT sequences for file systems:
 %a     Free blocks available to non-superuser 
 %b     Total data blocks
 %c     Total file nodes
 %d     Free file nodes
 %f     Free blocks
 %i     File System ID in hex
 %l     Maximum length of filenames
 %n     File name
 %s     Block size (for faster transfer)
 %S     Fundamental block size (for block counts)
 %t     Type in hex
 %T     Type in human readable form
WARNING: the per-user gcroots dir /nix/var/nix/gcroots/per-user/mudrii should belong to user
 id 1000
setting up tmpfiles                                        
```

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```sh
nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67, NixOS, 19.03.173361.ec2cacb15ef (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173361.ec2cacb15ef"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67247
