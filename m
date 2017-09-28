From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [17.03] Cannot use logcheck service
Date: Thu, 28 Sep 2017 18:55:03 +0000
Message-ID: <29906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29906
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/i6g8dvhj0md9z8gwrxna76331fzczgxd-logcheck-default-rules.drv
  /nix/store/fxvqjcfzgplfjyv1ljhxx595ijm2cd57-logcheck-rules-dir.drv
  /nix/store/501b16p4si3y03fw3xx704j0kkcn0lwn-system-crontab.drv
  /nix/store/0966hxbx541gk0xlaaxny3909ds2gl7d-crontabs.drv
  /nix/store/9xd74za99wk1iiqx1bnjgram0xmzyx7r-etc.drv
  /nix/store/bkcwdqqim39dw95mbfwpj8bglhgzbk9k-nixos-system-nixos-17.03.1861.ad6265dbfa.drv
building path(s) ‘/nix/store/03k0xz8di9gqc3xxhvzzcbq1gy0c7k51-logcheck-default-rules’
rm: cannot remove '/nix/store/03k0xz8di9gqc3xxhvzzcbq1gy0c7k51-logcheck-default-rules/logcheck.logfiles.d': Is a directory
builder for ‘/nix/store/i6g8dvhj0md9z8gwrxna76331fzczgxd-logcheck-default-rules.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/fxvqjcfzgplfjyv1ljhxx595ijm2cd57-logcheck-rules-dir.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/501b16p4si3y03fw3xx704j0kkcn0lwn-system-crontab.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0966hxbx541gk0xlaaxny3909ds2gl7d-crontabs.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9xd74za99wk1iiqx1bnjgram0xmzyx7r-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bkcwdqqim39dw95mbfwpj8bglhgzbk9k-nixos-system-nixos-17.03.1861.ad6265dbfa.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bkcwdqqim39dw95mbfwpj8bglhgzbk9k-nixos-system-nixos-17.03.1861.ad6265dbfa.drv’ failed
```

### Steps to reproduce

```
  services.logcheck = {
    enable = true;
    files = [ "/var/log/messages" "/var/log/mail" ];
    mailTo = "example@example.tld";
    timeOfDay = "*"; # run every hour. Silent when nothing special was logged
  };
```


## Technical details

* System: 17.03.1861.ad6265dbfa (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1861.ad6265dbfa"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29906
