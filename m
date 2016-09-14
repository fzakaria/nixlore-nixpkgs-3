From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no validation on systemd timer during build time
Date: Wed, 14 Sep 2016 17:06:10 +0000
Message-ID: <18594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18594
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is no build time validation for systemd timers and probably could be a systemd check to make sure that OnCalendar field is correct.
### Steps to reproduce
1. Create systemd timer like:

```
systemd.services.my-cron = {                 
    preStart = ''                                                             
       # just check if the command is for sure installed                       
       exec command --help
    '';                                                                       
     script = ''exec command import'';
     startAt = "* *-*-* 06:00:00";                                             
     restartIfChanged = false;                                                 
     stopIfChanged = false;                                                    
};  
```
1. nixos-rebuild build
2. Configuration is build but the timer specification is incorrect. This configuration throws no error on build time (ticket ticket) and on activation time (#18593).
## Technical details
- System: (NixOS: 16.09pre-git)
- Nix version: (run nix-env (Nix) 1.11.2)
- Nixpkgs version: (run 15.09.1134.19a3dd8)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18594
