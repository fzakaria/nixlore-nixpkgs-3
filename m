From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytest-localserver broke unstable
Date: Tue, 30 May 2017 13:34:58 +0000
Message-ID: <26237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26237
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pytest-localserver` broke unstable for me.
Full backtrace below.

### Steps to reproduce

Rebuild on a908ad6fd3, which is unstable atm.

## Technical details

* System: 17.09pre107928.65477dcd34 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre108224.a908ad6fd3"
* Sandboxing enabled: build-use-sandbox = true

Pinging maintainer of pytest-localserver @DamienCassou 

```
builder for ‘/nix/store/xkwr7cprpzjxkqnm5vmpbyybww9fz0aq-python3.6-pytest-localserver-0.3.5.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/w7h84s8dhq9vfb0zaid7hvy4rjjipx93-vdirsyncer-0.15.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gki59xi3k0vn75z3rhzz00q3plx698qi-khal-0.9.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jj9gipn3xb40chxw4c4z1yms975ixn3b-system-path.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/rf8aiq5x6z9kkxxkg6h4c9p33d5ya9qk-dbus-1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8x9ydlzn5fayrcj4cv26mqlh70bz8zph-unit-polkit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8014zzjpxhz127q8lyj30196liixq5fa-unit-systemd-fsck-.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/n3z4jlq2xaghq23nb54plg2lf3b6ml5j-xsession.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9jmqm81jd01sa4x1d000vgs8g6dq9k0r-desktops.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kkrf5mr3g5ilc5nsi205s2n7x1agbm1j-unit-dbus.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vszfd80crn5zka3j8w7xfna2xxsaip24-sddm.conf.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/zbnd72rvnbwanzrgpziq1smjfgnc94xi-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/7qqb0va2l0ajblh3jhzinbsy24ar7nzz-user-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/505m9bb09rxn542sxk9nq1yxjrgp931a-etc.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/ka4wc87wj8k7fldlapiqdny0q0ymshxp-nixos-system-terry-17.09pre108224.a908ad6fd3.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/ka4wc87wj8k7fldlapiqdny0q0ymshxp-nixos-system-terry-17.09pre108224.a908ad6fd3.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26237
