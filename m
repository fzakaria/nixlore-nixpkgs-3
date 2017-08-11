From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban's docs install to wrong path
Date: Fri, 11 Aug 2017 06:32:04 +0000
Message-ID: <28145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28145
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ find $(nix-build --no-out-link '<nixpkgs>' -A fail2ban) -name doc
/nix/store/kj7viccl6yfvrvdl45dnyg7l98iw2j1y-fail2ban-0.9.6/usr/share/doc
```
I think this should be installed to `$out/share/doc` rather than `$out/usr/share/doc`.

## Technical details
- System: 17.03.1645.08bc48049c (Gorilla)
- Nix version: nix-env (Nix) 1.11.13
- Nixpkgs version: "17.03.1645.08bc48049c"
- Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28145
