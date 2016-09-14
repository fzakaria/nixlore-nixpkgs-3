From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos successfully activate broken systemd timer
Date: Wed, 14 Sep 2016 17:01:48 +0000
Message-ID: <18593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18593
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have systemd service with timer. When I activate configuration, nixos exits successfully but timer configuration is broken.
### Steps to reproduce
1. Add some broken timer 

```
+  100     systemd.services.my-cron = {                 
+  101       preStart = ''                                                             
+  102         # just check if the command is for sure installed                       
+  103         exec command --help
+  104       '';                                                                       
+  105       script = ''exec command import'';
+  106       startAt = "* *-*-* 06:00:00";                                             
+  107       restartIfChanged = false;                                                 
+  108       stopIfChanged = false;                                                    
   109     };  
```
1. `nixos-rebuild switch`, activation scripts says everything is good
2. `systemctl cat my-cron.timer`

```
Failed to parse calendar specification, ignoring: * *-*-* 06:00:00
```
## Technical details
- System: (NixOS: `16.09pre-git`)
- Nix version: (run `nix-env (Nix) 1.11.2`)
- Nixpkgs version: (run `15.09.1134.19a3dd8`)

I'm deploying 16.09 nixpkgs using NixOps to instance created from 15.09 AMI.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18593
