From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer 13 doesn't accept connections on NixOS on 18.09 with KDE Plasma/sddm while logged in
Date: Sat, 01 Dec 2018 16:42:15 +0000
Message-ID: <51320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51320
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading from 18.03 to 18.09 on NixOS, Teamviewer no longer functions properly when trying to make an incoming connection to NixOS with Teamviewer 13.1.3026 installed.

### Steps to reproduce

Upgraded to NixOS 18.09 from 18.03, installed Teamviewer on NixOS 18.09 via having the following in the /etc/nixos/configuration.nix file (this config was the same for both 18.03 and 18.09):

```
  services.teamviewer.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.enable = true;
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1228.a4c4cbb613c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1228.a4c4cbb613c"`
 - channels(user): `"nixosuser-18.09.1228.a4c4cbb613c, nixpkgs-19.03pre158005.32340793aaf"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

## Other Notes

- Connections from NixOS to other Teamviewer computers works as expected.  Only incoming connections to NixOS are a problem.

- When connecting from another computer to NixOS 18.09 with Teamviewer with the user being logged in already on the NixOS box, the connection doesn't error out, but just shows an on-going "Connecting message" or spinning activity icon without ever showing anything else or completing the connection.  During the "Connecting message" or spinning activity icon from the box trying to make the inbound connection to the NixOS system, the logfiles of Teamview 13 on NixOS don't show anything of particular interest.  For example, this is all I observed during an inbound connection attempt:

```
2018/12/01 10:32:46.903  4835 139905296475904 GX0   Connection incoming, sessionID = -818000232
2018/12/01 10:32:58.269  4835 139903579100928 GX0   XClipboard: RequestClipboard as TARGETS (320)
2018/12/01 10:32:58.272  4835 139903579100928 GX0   XClipboard: RequestClipboard as text/html (547)
2018/12/01 10:32:58.272  4835 139903579100928 GX0   XClipboard: RequestClipboard as UTF8_STRING (385)
2018/12/01 10:32:58.273  4835 139903579100928 GX0   XClipboard: Got clipboard as 'text/html', size (n=134, c=134)
2018/12/01 10:32:58.274  4835 139903579100928 GX0   XClipboard: Got clipboard as 'UTF8_STRING', size (n=25, c=50)
```

-  When connecting from another computer to NixOS 18.09 with Teamviewer with no users being logged in already on the NixOS box (just the sddm login prompt screen showing), the connection does complete and the login screen can be observed remotely, but nothing can be typed into the login box to login remotely.

- Using either Teamviewer 13 or 14 on the system trying to remote connect inbound to the NixOS box with Teamviewer 13 makes no difference in the outcome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51320
