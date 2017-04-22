From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: fix argument handling of sddm
Date: Sat, 22 Apr 2017 21:43:16 +0000
Message-ID: <23264.c296403506@nixpkgs.nixlore.dev>
In-Reply-To: <23264@nixpkgs.nixlore.dev>
References: <23264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23264#issuecomment-296403506
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra That's unfortunate... Does it break slim on the master branch as well (IIRC slim doesn't get any updates anymore)? And do we know the exact xsession parameters when called from slim?

Regarding my setup: For some very strange reason SDDM stopped providing **any** parameters (only $0 (obviously)) when calling the xsession script. I have no idea how this could happen (I don't remember changing my configuration or nixpkgs).

In order to see the parameters I've inserted:
```bash
      >&2 echo "xsession-parameter:"
      >&2 echo "$0"
      while [ $# -ge 1 ]; do
        >&2 echo "$1"
        shift
      done
      >&2 echo "xsession-parameter(end)"
```

At the following file: `nixos/modules/services/x11/display-managers/default.nix`
Directly after the following lines:
```bash
  # file provided by services.xserver.displayManager.session.script
  xsession = wm: dm: pkgs.writeScript "xsession"
    ''
      #! ${pkgs.bash}/bin/bash
```

Output from `journalctl --boot`:
```
-- Logs begin at Wed 2017-03-29 23:25:46 CEST, end at Sat 2017-04-22 23:23:56 CEST. --
[...]
Apr 22 23:23:39 localhost sddm-greeter[958]: Reading from "/nix/store/9bffhwsxn58k0rkj7idny1b66yci69sx-desktops/none + i3.desktop"
Apr 22 23:23:39 localhost sddm[937]: Message received from greeter: Login
Apr 22 23:23:39 localhost sddm[937]: Reading from "/nix/store/9bffhwsxn58k0rkj7idny1b66yci69sx-desktops/none + i3.desktop"
Apr 22 23:23:39 localhost sddm[937]: Reading from "/nix/store/9bffhwsxn58k0rkj7idny1b66yci69sx-desktops/none + i3.desktop"
Apr 22 23:23:39 localhost sddm[937]: Session "/nix/store/9bffhwsxn58k0rkj7idny1b66yci69sx-desktops/none + i3.desktop" selected, command: "/nix/store/465cd4i3w615vbhznpl4pv3c2hmpa1ab-xsession 'none + i3'"
Apr 22 23:23:39 localhost sddm-helper[1000]: [PAM] Starting...
Apr 22 23:23:39 localhost sddm-helper[1000]: [PAM] Authenticating...
Apr 22 23:23:39 localhost sddm-helper[1000]: [PAM] Preparing to converse...
Apr 22 23:23:39 localhost sddm-helper[1000]: [PAM] Conversation with 1 messages
Apr 22 23:23:39 localhost sddm-helper[1000]: [PAM] returning.
Apr 22 23:23:39 localhost sddm[937]: Authenticated successfully
Apr 22 23:23:39 localhost sddm-greeter[958]: Message received from daemon: LoginSucceeded
Apr 22 23:23:39 localhost sddm-helper[1000]: pam_unix(sddm:session): session opened for user john by (uid=0)
Apr 22 23:23:39 localhost systemd[1]: Created slice User Slice of john.
Apr 22 23:23:39 localhost systemd[1]: Starting User Manager for UID 1001...
Apr 22 23:23:39 localhost systemd[1001]: pam_unix(systemd-user:session): session opened for user john by (uid=0)
Apr 22 23:23:39 localhost systemd-logind[920]: New session 2 of user john.
Apr 22 23:23:39 localhost systemd[1]: Started Session 2 of user john.
Apr 22 23:23:39 localhost sddm-helper[948]: [PAM] Closing session
Apr 22 23:23:39 localhost sddm-helper[948]: [PAM] Ended.
Apr 22 23:23:39 localhost sddm[937]: Auth: sddm-helper exited successfully
Apr 22 23:23:39 localhost sddm[937]: Greeter stopped.
Apr 22 23:23:39 localhost systemd[1001]: Reached target Timers.
Apr 22 23:23:39 localhost systemd[1001]: Reached target Sockets.
Apr 22 23:23:39 localhost systemd[1001]: Reached target Paths.
Apr 22 23:23:39 localhost xsession[1009]: xsession-parameter:
Apr 22 23:23:39 localhost xsession[1009]: /nix/store/465cd4i3w615vbhznpl4pv3c2hmpa1ab-xsession
Apr 22 23:23:39 localhost xsession[1009]: xsession-parameter(end)
Apr 22 23:23:39 localhost systemd[1001]: Reached target Basic System.
Apr 22 23:23:39 localhost systemd[1001]: Starting SSH Agent...
Apr 22 23:23:39 localhost systemd[1001]: Started SSH Agent.
Apr 22 23:23:39 localhost systemd[1001]: Reached target Default.
Apr 22 23:23:39 localhost systemd[1001]: Startup finished in 10ms.
Apr 22 23:23:39 localhost systemd[1]: Started User Manager for UID 1001.
Apr 22 23:23:39 localhost sddm-helper[1000]: Starting: "/nix/store/465cd4i3w615vbhznpl4pv3c2hmpa1ab-xsession /nix/store/465cd4i3w615vbhznpl4pv3c2hmpa1ab-xsession 'none + i3'"
Apr 22 23:23:39 localhost sddm-helper[1009]: Adding cookie to "/home/john/.Xauthority"
Apr 22 23:23:39 localhost sddm[937]: Session started
Apr 22 23:23:39 localhost xsession[1009]: xsession-parameter:
Apr 22 23:23:39 localhost xsession[1009]: /nix/store/465cd4i3w615vbhznpl4pv3c2hmpa1ab-xsession
Apr 22 23:23:39 localhost xsession[1009]: xsession-parameter(end)
[...]
```

But it looks like the script should've been called with parameters: `command: "/nix/store/465cd4i3w615vbhznpl4pv3c2hmpa1ab-xsession 'none + i3'"`
