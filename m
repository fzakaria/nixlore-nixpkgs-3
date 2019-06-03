From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11 user session is not initialized correctly using lightdm
Date: Mon, 03 Jun 2019 22:15:44 +0000
Message-ID: <62639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62639
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The user session (systemd-logind) is often not initialized correctly. I don't understand exactly what's broken but the results are:
- audio doesn't work as the user lacks permission to access the mixer (alsa)
- systemd user services are not working
- some application are not working because $XDG_RUNTIME_DIR is not set
- $XDG_SESSION_ID is not set

More info:
```
$ loginctl show-session 5
Id=5                                  
User=1000                             
Name=my-user                              
Timestamp=Mon 2019-06-03 21:44:56 CEST
TimestampMonotonic=5898518836         
VTNr=7                                
Seat=seat0                            
Display=:0                            
Remote=no                             
Service=lightdm                       
Desktop=none+bspwm                    
Scope=session-5.scope                 
Leader=17083                          
Audit=5                               
Type=x11                              
Class=user                            
Active=yes                            
State=opening                         
IdleHint=no                           
IdleSinceHint=0                       
IdleSinceHintMonotonic=0              
LockedHint=no                         

$ systemctl --user status                                                           
Failed to read server status: Process org.freedesktop.systemd1 exited with status 1 
```

### Steps to reproduce
The session is `none+bspwm`, affects both slim and lightdm.

## Technical details
- system: `"x86_64-linux"`                                                               
- host os: `Linux 5.1.4, NixOS, 19.03.172725.a59b6608f97 (Koi)`                          
- multi-user?: `yes`                                                                     
- sandbox: `yes`                                                                         
- version: `nix-env (Nix) 2.2.2`                                                         
- channels(root): `"nixos-19.03.172786.606306e0eaa, unstable-19.09pre181629.ae71c13a92f"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                          

---
#33451 may be related

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62639
