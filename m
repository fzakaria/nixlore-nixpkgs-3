From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: display-manager.service fails to start.
Date: Sat, 01 Jun 2019 12:04:26 +0000
Message-ID: <62383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62383
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
 After an upgrade from unstable ``aa440d87866`` to ``0c6fb79dd70`` my display-manager.service fails to start.

Here's the output of ``systemctl status display-manager.service``:
```
● display-manager.service - X11 Server
   Loaded: loaded (/nix/store/a6gp38178fkpy71dfymhbw9rfgg25qds-unit-display-manager.service/display-manager.service; linked; vendor preset: enabled)
   Active: active (running) since Sat 2019-06-01 01:24:08 CEST; 12h ago
  Process: 1048 ExecStartPre=/nix/store/qaicyxpw6ika37p5w1cdfgnxijaqc7wa-unit-script-display-manager-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1050 (slim)
    Tasks: 4 (limit: 4915)
   Memory: 295.7M
   CGroup: /system.slice/display-manager.service
           └─1059 /nix/store/xaxh4gc8lkygb42bvxw9kfmawk4isn6s-xorg-server-1.20.4/bin/X -config /nix/store/4xj78h0ajam5xqajwvvnyq88yl6m8q58-xserver.conf -xkbdir /nix/store/lkibv9kldbiw9bda38p8fq2spsbvj3zr-xkeyboard-config-2.24/etc/X11/xkb -logfile /dev/null :0 vt7 ->
           ‣ 1050 /nix/store/4jf73l2dq6ldj1n30113hfc3yffq9l77-slim-1.3.6/bin/slim

jun 01 01:24:09 thinknix display-manager[1050]: (II) evdev: TPPS/2 IBM TrackPoint: initialized for relative axes.
jun 01 01:24:09 thinknix display-manager[1050]: (**) TPPS/2 IBM TrackPoint: (accel) keeping acceleration scheme 1
jun 01 01:24:09 thinknix display-manager[1050]: (**) TPPS/2 IBM TrackPoint: (accel) acceleration profile 0
jun 01 01:24:09 thinknix display-manager[1050]: (**) TPPS/2 IBM TrackPoint: (accel) acceleration factor: 2.000
jun 01 01:24:09 thinknix display-manager[1050]: (**) TPPS/2 IBM TrackPoint: (accel) acceleration threshold: 4
jun 01 01:24:10 thinknix slim[1050]: pam_env(slim:session): non-alphanumeric key '--reverse     --cycle     --multi     --select-1     --exit-0     --no-height     --ansi     --bind=alt-z:toggle-preview     --bind=alt-w:toggle-preview-wrap     --bind=alt-s:toggle-s>
jun 01 01:24:10 thinknix slim[1050]: pam_env(slim:session): non-alphanumeric key '"' in /nix/store/najv38pmnxsrs7i50qzkdjk2nxjfp9mh-pam-environment', ignoring
jun 01 01:24:10 thinknix slim[1050]: pam_unix(slim:session): session opened for user bart by (uid=0)
jun 01 01:24:10 thinknix display-manager[1050]: (II) AIGLX: Suspending AIGLX clients for VT switch
jun 01 01:24:10 thinknix display-manager[1050]: /nix/store/8scdy7s8c083j6knfvalcanfj0xljigw-xauth-1.0.10/bin/xauth:  file /home/bart/.Xauthority does not exist
```
Here's my config:  https://github.com/magnetophon/nixosConfig/blob/master/machines/thinknix/default.nix

Here's the lines mentioned in the status report:
https://github.com/magnetophon/nixosConfig/blob/master/common.nix#L551-L568

Afaik, this part of the conf hasn't changed in ages.

What's also weird: when I boot into ``aa440d87866`` and run ``nixos-rebuild switch`` I end up with another generation of  ``0c6fb79dd70``.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, NixOS, 19.09pre181231.aa440d87866 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(bart): `""`
 - channels(root): `"nixos-19.09pre181292.0c6fb79dd70"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62383
