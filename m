From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_kwallet5 integration broken
Date: Tue, 22 Aug 2017 15:41:34 +0000
Message-ID: <28469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28469
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sometime between the 17.03 release and today, the pam_kwallet5 module (which unlocks your KDE wallet using your login password when you authenticate via a display manager) quit working.

Here's what I can find in syslog:

```
  sddm-helper[7630]: [PAM] Starting...
  sddm-helper[7630]: [PAM] Authenticating...
  sddm-helper[7630]: [PAM] Preparing to converse...
  sddm-helper[7630]: [PAM] Conversation with 1 messages
  sddm-helper[7630]: pam_kwallet5(sddm:auth): (null): pam_sm_authenticate
  sddm-helper[7630]: [PAM] returning.
         sddm[4233]: Authenticated successfully
 sddm-greeter[4774]: Message received from daemon: LoginSucceeded
  sddm-helper[7630]: pam_kwallet5(sddm:setcred): pam_kwallet5: pam_sm_setcred
  sddm-helper[7630]: pam_unix(sddm:session): session opened for user benley by (uid=0)
         systemd[1]: Created slice User Slice of benley
  sddm-helper[7630]: pam_kwallet5(sddm:session): pam_kwallet5: pam_sm_open_session
  sddm-helper[7630]: pam_kwallet5(sddm:session): pam_kwallet5: final socket path: /run/user/1000/kwallet5.socket
  sddm-helper[7658]: pam_kwallet5: could not execute kwalletd from /nix/store/95i4w3jxijhk90294g3nybdx92r2vis4-kwallet-5.36.0/bin/kwalletd5
  sddm-helper[7630]: pam_kwallet5(sddm:session): pam_kwallet5: Impossible to write walletKey to walletPipe

```

The issue is probably just that pam_kwallet5 is looking for the kwalletd5 binary in the wrong spot.

### Steps to reproduce

Run NixOS with:

```nix
{ config, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    displayManager.sddm.enable = true;
    desktopManager.plasma5.enable = true;
  };

  ### This should already be true when you set plasma5.enable above
  ### but to be explicit:
  # security.pam.services.sddm.enableKwallet = true;
}
```

Login to a graphical session and initialize kde wallet with the same password
as your login password.  Log out and back in.


## Technical details

* System: NixOS 17.09.git.129f8d7 (Hummingbird)
* Nix version: 1.11.13
* Nixpkgs version: 17.09.git.129f8d7e99
* Sandboxing enabled: true

Kernel version: 4.12.7 (but it's the same under 4.9)

My entire nixos config can be found here: https://github.com/benley/dotfiles/blob/26728cf6d81f94b0bb8a8bc74694517c0488f434/machines/ein/configuration.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28469
