From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: htpasswd from thttpd segfaults
Date: Sun, 06 Aug 2017 19:30:45 +0000
Message-ID: <27990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27990
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
htpasswd from the thttpd package segfaults after the password has been entered and confirmed. Issue exists both on nixos-17.03 and unstable.


### Steps to reproduce
```
nix-shell -p 'with import ./. {}; thttpd' --run 'htpasswd -c /tmp/asdf linus'
```

## Technical details
- System: 17.03.1645.08bc48049c (Gorilla)
- Nix version: nix-env (Nix) 1.11.13
- Nixpkgs version: "17.03.1645.08bc48049c"
- Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27990
