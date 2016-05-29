From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't enable user service: Too many levels of symbolic links
Date: Sun, 29 May 2016 15:34:59 +0000
Message-ID: <15806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15806
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to enable a systemd user service, I get a `Too many levels of symbolic links`.
### Steps to reproduce
1. Add this to your `configuration.nix`
   
   ```
   {
   systemd.user.services.emacs = {
       description                 = "Emacs: the extensible, self-documenting text editor";
   
       serviceConfig               = {
         Type      = "forking";
         ExecStart = "${bigEmacs}/bin/emacs --daemon";
         ExecStop  = "${bigEmacs}/bin/emacsclient --eval (kill-emacs)";
         Restart   = "always";
       };
   }
   ```
2. run `sudo nixos-rebuild switch`
3. run `systemctl --user enable emacs`
## Technical details
- System: NixOS: `channels/nixos-unstable` d231cdf51fd00400f20815d5e2a7c84d1d23f891
- Nix version: 1.11.2
- Nixpkgs version: `channels/nixos-unstable` d231cdf51fd00400f20815d5e2a7c84d1d23f891

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15806
