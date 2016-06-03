From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use the Yubikey Neo as a smartcard in GnuPG?
Date: Fri, 03 Jun 2016 15:04:56 +0000
Message-ID: <15960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15960
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have tried using my Yubikey Neo as a smartcard for GnuPG, but the latter has trouble accessing the scdaemon.
### Steps to reproduce
- My `configuration.nix` has the following relevant settings:

```
environment.systemPackages = with pkgs; [
  gnupg opensc pcsctools libu2f-host yubikey-personalization
];
services.pcscd.enable = true;
services.xserver.displayManager.sessionCommands = ''
    # https://github.com/NixOS/nixpkgs/commit/5391882ebd781149e213e8817fba6ac3c503740c
    gpg-connect-agent /bye
    GPG_TTY=$(tty)
    export GPG_TTY
'';
users.extraUsers.joko = {
  isNormalUser = true;
  extraGroups = [ "wheel" "input" "audio" "video" ];
};
services.udev.packages = [
  pkgs.libu2f-host
  pkgs.yubikey-personalization
];
```
- Plug in Yubikey Neo.
- Run `gpg2 --card-status`

I get the following message:

```
gpg: DBG: locking for '/home/joko/.gnupg/gnupg_spawn_agent_sentinel.lock' done via O_EXCL
gpg: error getting version from 'scdaemon': No SmartCard daemon
gpg: OpenPGP card not available: No SmartCard daemon
```
## Technical details
- System: NixOS 16.09pre84660.e05dd52 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84660.e05dd52"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15960
