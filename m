From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatic upgrade kernel-panic'ed NixOS
Date: Thu, 23 Nov 2017 19:32:46 +0000
Message-ID: <31985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31985
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The automatic upgrade kernel-panic'ed my NixOS

### Steps to reproduce
Have the automatic upgrade kick in

## Technical details

Journal has this:
```
Nov 23 09:00:08 nixus-desktop systemd[1]: Starting NixOS Upgrade...
-- Subject: Unit nixos-upgrade.service has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit nixos-upgrade.service has begun starting up.
Nov 23 09:00:08 nixus-desktop xsession[1414]: [14:00:08][void AbstractOnlineStatus::handleReplyFinished(QN>
Nov 23 09:00:08 nixus-desktop xsession[1414]: [14:00:08][void AbstractOnlineStatus::handleOnlineStatusResu>
Nov 23 09:00:11 nixus-desktop nixos-upgrade-start[31375]: unpacking ‘https://nixos.org/channels/nixos-unst>
Nov 23 09:00:17 nixus-desktop nixos-upgrade-start[31375]: building Nix...
Nov 23 09:00:17 nixus-desktop nix-daemon[5006]: accepted connection from pid 31398, user root
Nov 23 09:00:17 nixus-desktop nix-daemon[5006]: accepted connection from pid 31408, user root
Nov 23 09:00:17 nixus-desktop nix-daemon[5006]: accepted connection from pid 31412, user root
Nov 23 09:00:17 nixus-desktop nix-daemon[5006]: accepted connection from pid 31424, user root
Nov 23 09:00:17 nixus-desktop nixos-upgrade-start[31375]: building the system configuration...
Nov 23 09:00:17 nixus-desktop nix-daemon[5006]: accepted connection from pid 31436, user root
Nov 23 09:00:19 nixus-desktop nix-daemon[5006]: accepted connection from pid 31446, user root
Nov 23 09:00:19 nixus-desktop nix-daemon[5006]: accepted connection from pid 31449, user root
Nov 23 09:00:22 nixus-desktop nixos[31459]: switching to system configuration /nix/store/z255crp4idh0b80a8>
Nov 23 09:00:22 nixus-desktop nixos-upgrade-start[31375]: stopping the following units: accounts-daemon.se>
Nov 23 09:00:22 nixus-desktop systemd[1]: Stopping Accounts Service...
-- Subject: Unit accounts-daemon.service has begun shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit accounts-daemon.service has begun shutting down.
Nov 23 09:00:22 nixus-desktop systemd[1]: Stopping Store Sound Card State...
-- Subject: Unit alsa-store.service has begun shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit alsa-store.service has begun shutting down.
Nov 23 09:00:22 nixus-desktop systemd[1]: Stopped Accounts Service.
-- Subject: Unit accounts-daemon.service has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit accounts-daemon.service has finished shutting down.
Nov 23 09:00:22 nixus-desktop systemd[1]: Stopping apparmor.service...
-- Subject: Unit apparmor.service has begun shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit apparmor.service has begun shutting down.
Nov 23 09:00:22 nixus-desktop systemd[1]: Stopping Kernel Auditing...
-- Subject: Unit audit.service has begun shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit audit.service has begun shutting down.
Nov 23 09:00:22 nixus-desktop systemd[1]: Stopped Disable kernel module loading.
-- Subject: Unit disable-kernel-module-loading.service has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit disable-kernel-module-loading.service has finished shutting down.
Nov 23 09:00:22 nixus-desktop systemd[1]: Stopped Store Sound Card State.
-- Subject: Unit alsa-store.service has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit alsa-store.service has finished shutting down.
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: No rules
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: enabled 0
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: failure 1
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: pid 0
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: rate_limit 0
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: backlog_limit 64
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: lost 0
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: backlog 0
Nov 23 09:00:22 nixus-desktop kmlli2raxc2yszjjkm4kqw112h0qna8j-audit-stop[31501]: backlog_wait_time 60000
Nov 23 09:00:22 nixus-desktop audit[31500]: AVC apparmor="STATUS" operation="profile_remove" profile="unconfined" name="/nix/store/myhysv00bgxjl9kimpz6kp7wlpsiyml5-dnscrypt-proxy-1.9.5/bin/d>
Nov 23 09:00:22 nixus-desktop apparmor_parser[31500]: Removal succeeded for "/nix/store/myhysv00bgxjl9kimpz6kp7wlpsiyml5-dnscrypt-proxy-1.9.5/bin/dnscrypt-proxy".
Nov 23 09:00:22 nixus-desktop kernel: BUG: unable to handle kernel paging request at fffffffdf90f8180
```

System info:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.1-hardened, NixOS, 18.03.git.44f1d45 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`
 - channels(nequi): `"unstable-18.03pre120249.9ea242c617"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Could have to do with something incompatible with the 4.14 kernel...
Never had this with 4.13.x.

Does anybody have an idea where to look next?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31985
