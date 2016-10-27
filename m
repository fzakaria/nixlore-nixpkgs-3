From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X Server no longer starts up
Date: Thu, 27 Oct 2016 17:09:27 +0000
Message-ID: <19930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19930
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just rebuilt my full system from the `master` branch.
Upon reboot, X will not start anymore, it reports the following:

```
Oct 27 13:02:29 nixus systemd[1]: Starting X11 Server...
Oct 27 13:02:29 nixus systemd[1]: Started X11 Server.
Oct 27 13:02:29 nixus display-manager[918]: /nix/store/xvfm331xijr6xd1il3l48rz0qi9bfm72-xsession 'xterm + i3' - xterm + i3
Oct 27 13:02:29 nixus display-manager[918]: /nix/store/xvfm331xijr6xd1il3l48rz0qi9bfm72-xsession 'xterm' - xterm
Oct 27 13:02:29 nixus display-manager[918]: /nix/store/xvfm331xijr6xd1il3l48rz0qi9bfm72-xsession 'none + i3' - none + i3
Oct 27 13:02:29 nixus display-manager[918]: /nix/store/xvfm331xijr6xd1il3l48rz0qi9bfm72-xsession 'xterm + i3' - xterm + i3
Oct 27 13:02:29 nixus display-manager[918]: /nix/store/xvfm331xijr6xd1il3l48rz0qi9bfm72-xsession 'xterm' - xterm
Oct 27 13:02:29 nixus display-manager[918]: /nix/store/xvfm331xijr6xd1il3l48rz0qi9bfm72-xsession 'none + i3' - none + i3
Oct 27 13:02:29 nixus display-manager[918]: /nix/store/2wb8fqwpm2yw1ah1r0m9lxzyfnrv7sny-xauth-1.0.9/bin/xauth:  file /var/run/slim.auth does not exist
Oct 27 13:02:29 nixus display-manager[918]: (EE)
Oct 27 13:02:29 nixus display-manager[918]: Fatal server error:
Oct 27 13:02:29 nixus display-manager[918]: (EE) Cannot open log file "/nix/store/3am4s2bcm1h44cf30ysqq3jniryy4rxl-xorg-server-1.18.4/var/log/Xorg.0.log"
Oct 27 13:02:29 nixus display-manager[918]: (EE)
Oct 27 13:02:29 nixus display-manager[918]: (EE)
Oct 27 13:02:29 nixus display-manager[918]: Please consult the The X.Org Foundation support
Oct 27 13:02:29 nixus display-manager[918]:          at http://wiki.x.org
Oct 27 13:02:29 nixus display-manager[918]:  for help.
Oct 27 13:02:29 nixus display-manager[918]: (EE)
```
### Steps to reproduce
- `nixos-rebuild boot -I nixpkgs=/home/nequi/dev/nixpkgs`
## Technical details
- System:17.03pre94330.d333ec5 (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre94330.d333ec5"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19930
