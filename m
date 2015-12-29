From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package postfix contains broken symlinks
Date: Tue, 29 Dec 2015 11:24:39 +0000
Message-ID: <12017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12017
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using master at 2c9369dc439ef7e68ed4839b16dad0d2d7628b96

```
$ nix-build pkgs/top-level/all-packages.nix -A postfix          
/nix/store/ws409j26y1831n04nmn21lil75p5mm6p-postfix-3.0.3
$ tree /nix/store/ws409j26y1831n04nmn21lil75p5mm6p-postfix-3.0.3/bin
/nix/store/ws409j26y1831n04nmn21lil75p5mm6p-postfix-3.0.3/bin
├── mailq -> installdir/nix/store/ws409j26y1831n04nmn21lil75p5mm6p-postfix-3.0.3/bin/sendmail
├── newaliases -> installdir/nix/store/ws409j26y1831n04nmn21lil75p5mm6p-postfix-3.0.3/bin/sendmail
├── postalias
├── postcat
├── postconf
├── postdrop
├── postfix
├── postkick
├── postlock
├── postlog
├── postmap
├── postmulti
├── postqueue
├── postsuper
└── sendmail
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12017
