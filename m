From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pinentry: add GNOME frontend
Date: Sat, 16 Dec 2017 00:28:36 +0000
Message-ID: <27468.c352144603@nixpkgs.nixlore.dev>
In-Reply-To: <27468@nixpkgs.nixlore.dev>
References: <27468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27468#issuecomment-352144603
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17.09 with the revert reverted, I can reproduce this issue on my system

Here is the relevant portion from the journal:
```
Dec 16 01:11:57 yolovo systemd[19988]: Started GnuPG cryptographic agent and passphrase cache.
Dec 16 01:11:57 yolovo gpg-agent[19997]: gpg-agent (GnuPG) 2.2.3 starting in supervised mode.
Dec 16 01:11:57 yolovo gpg-agent[19997]: using fd 3 for std socket (/run/user/1000/gnupg/S.gpg-agent)
Dec 16 01:11:57 yolovo gpg-agent[19997]: using fd 4 for ssh socket (/run/user/1000/gnupg/S.gpg-agent.ssh)
Dec 16 01:11:57 yolovo gpg-agent[19997]: listening on: std=3 extra=-1 browser=-1 ssh=4
Dec 16 01:12:06 yolovo gpg-agent[19997]: No $DBUS_SESSION_BUS_ADDRESS found, falling back to curses
Dec 16 01:12:06 yolovo gpg-agent[19997]: Failed to lookup password for key s/162F8C3CF3C122E6E5A694519EE2006322D9B3F5 with secret service: Cannot autolaunch D-Bus without X11 $DISPLAY
Dec 16 01:12:06 yolovo gpg-agent[19997]: failed to unprotect the secret key: No such file or directory
Dec 16 01:12:06 yolovo gpg-agent[19997]: failed to read the secret key
Dec 16 01:12:06 yolovo gpg-agent[19997]: ssh sign request failed: No such file or directory <Pinentry>
```
The relevant settings from my NixOS config:
```
    services.xserver = {
      desktopManager.default = "none";
      desktopManager.xterm.enable = false;
      windowManager.default = "i3";
      windowManager.i3.enable = true;
      displayManager.slim.enable = true;
  };


  programs.gnupg.agent.enable = true;
  programs.gnupg.agent.enableSSHSupport = true;
```
