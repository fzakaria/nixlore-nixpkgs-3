From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Wed, 05 Sep 2018 17:10:04 +0000
Message-ID: <15653.c418808098@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-418808098
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I bumped into this today. My nixos-version: 18.09pre150708.083220867c7 (Jellyfish)
```
$ systemctl --user
Failed to list units: Process org.freedesktop.systemd1 exited with status 1

$ export XDG_RUNTIME_DIR=/run/user/$(id -u)

$ systemctl --user
UNIT                                 LOAD   ACTIVE SUB       DESCRIPTION                                            
sys-devices-virtual-net-wg0.device   loaded active plugged   /sys/devices/virtual/net/wg0                           
sys-devices-virtual-net-wg1.device   loaded active plugged   /sys/devices/virtual/net/wg1                           
sys-subsystem-net-devices-wg0.device loaded active plugged   /sys/subsystem/net/devices/wg0                         
sys-subsystem-net-devices-wg1.device loaded active plugged   /sys/subsystem/net/devices/wg1                         
-.mount                              loaded active mounted   Root Mount                                             
boot.mount                           loaded active mounted   /boot                                                  
dev-hugepages.mount                  loaded active mounted   /dev/hugepages                                         
dev-mqueue.mount                     loaded active mounted   /dev/mqueue                                            
flims.mount                          loaded active mounted   /flims                                                 
mnt-kktdr.backup.mount               loaded active mounted   /mnt/kktdr.backup                                      
mnt-kktdr.extend.mount               loaded active mounted   /mnt/kktdr.extend                                      
nix-store.mount                      loaded active mounted   /nix/store                                             
run-keys.mount                       loaded active mounted   /run/keys                                              
run-user-1000.mount                  loaded active mounted   /run/user/1000                                         
run-wrappers.mount                   loaded active mounted   /run/wrappers                                          
sys-kernel-debug.mount               loaded active mounted   /sys/kernel/debug                                      
tmp.mount                            loaded active mounted   /tmp                                                   
init.scope                           loaded active running   System and Service Manager                             
syncthing.service                    loaded active running   Syncthing - Open Source Continuous File Synchronization
-.slice                              loaded active active    Root Slice                                             
gpg-agent-ssh.socket                 loaded active listening GnuPG cryptographic agent (ssh-agent emulation)        
gpg-agent.socket                     loaded active listening GnuPG cryptographic agent and passphrase cache         
pulseaudio.socket                    loaded active listening Sound System                                           
basic.target                         loaded active active    Basic System                                           
default.target                       loaded active active    Default                                                
paths.target                         loaded active active    Paths                                                  
sockets.target                       loaded active active    Sockets                                                
timers.target                        loaded active active    Timers                                                 

LOAD   = Reflects whether the unit definition was properly loaded.
ACTIVE = The high-level unit activation state, i.e. generalization of SUB.
SUB    = The low-level unit activation state, values depend on unit type.

28 loaded units listed. Pass --all to see loaded but inactive units, too.
To show all installed unit files use 'systemctl list-unit-files'.
```
