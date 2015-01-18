From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dovecot service doesn't start on reboot
Date: Sun, 18 Jan 2015 20:50:04 +0000
Message-ID: <5830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dovecot service doesn't start on reboot (valid for `NixOS release-14.12`)

```
Jan 18 20:21:06 mail dovecot2-start[1416]: Error: bind(#ipv4-address#, 993) failed: Cannot assign requested address
Jan 18 20:21:06 mail dovecot[1416]: master: Error: bind(#ipv4-address#, 993) failed: Cannot assign requested address
Jan 18 20:21:06 mail dovecot2-start[1416]: Error: service(imap-login): listen(#ipv4-address#, 993) failed: Cannot assign requested address
Jan 18 20:21:06 mail dovecot[1416]: master: Error: service(imap-login): listen(#ipv4-address#, 993) failed: Cannot assign requested address
```

Someone had the same issue which was resolved in Red Hat https://bugzilla.redhat.com/show_bug.cgi?id=871623#c7

I've checked how, seems the PreStart script checks until NetworkManager is started with 30sec timeout and then it starts dovecot

```
~/tmp $ wget http://mirror.vutbr.cz/fedora/development/rawhide/x86_64/os/Packages/d/dovecot-2.2.15-2.fc22.x86_64.rpm
~/tmp $ rpm2cpio dovecot-2.2.15-2.fc22.x86_64.rpm |cpio -idmv
~/tmp $ find . |grep service
./usr/lib/systemd/system/dovecot.service

~/tmp $ cat ./usr/libexec/dovecot/prestartscript
#!/bin/sh
/bin/systemctl -q is-enabled NetworkManager.service >/dev/null 2>&1 && /usr/bin/nm-online -q --timeout 30 ||:
```

I would suggest to add similar check with small timeout which would ensure that interfaces are UP.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/dovecot.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5830
