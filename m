From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-timesyncd.service clutters /tmp and /var/tmp with junk
Date: Fri, 25 Sep 2015 11:03:30 +0000
Message-ID: <10054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10054
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a bunch of seemingly pointless directories lying around that were created by systemd-timesyncd.service:

```
$ ls -ld {/var,}/tmp/*timesy*
drwx------ 3 root root   60 Sep 25 12:34 /tmp/systemd-private-c39d604531f449d3a781a5a4e3f428e4-systemd-timesyncd.service-Ik2ON7
drwx------ 3 root root 4096 Sep 22 19:56 /var/tmp/systemd-private-1bf24b2b311d4f58b75e7dccfaf4af50-systemd-timesyncd.service-m17v34
drwx------ 3 root root 4096 Sep 20 07:53 /var/tmp/systemd-private-80342e2eac1a4a75b75d5ab1cb44d97d-systemd-timesyncd.service-auuwq0
drwx------ 3 root root 4096 Sep 25 12:34 /var/tmp/systemd-private-c39d604531f449d3a781a5a4e3f428e4-systemd-timesyncd.service-HaQKXY
drwx------ 3 root root 4096 Sep 16 21:25 /var/tmp/systemd-private-d9a5713c00994dd8a56b6536c18ff73f-systemd-timesyncd.service-7ISQdt
drwx------ 3 root root 4096 Sep  3 19:02 /var/tmp/systemd-private-da3a0180a63a49d39b0238fb9ccf66bd-systemd-timesyncd.service-2qvnSr
```

IMHO, it would be nice if those were removed once they're no longer needed. Or even better: create them in `/run/systemd` or `/run/tmpfiles.d` in the first place; then at least they'd be gone after rebooting.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10054
