From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.attr.out contains no libraries
Date: Wed, 12 Dec 2018 22:18:24 +0000
Message-ID: <51923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51923
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Nixpkgs `7cbb09a2ecc85bc9ff699ee1a8ec5ac716986090`, `pkgsStatic.attr.out` contains no libraries.


### Steps to reproduce

```bash
$ find $(nix-build -A pkgsStatic.attr.out)
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/nl
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/nl/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/nl/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/gl
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/gl/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/gl/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/fr
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/fr/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/fr/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/de
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/de/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/de/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/cs
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/cs/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/cs/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/es
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/es/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/es/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/sv
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/sv/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/sv/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/pl
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/pl/LC_MESSAGES
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/share/locale/pl/LC_MESSAGES/attr.mo
/nix/store/ib7g6nvajncw2mq3gqr3j3wzcc65wmxd-attr-2.4.47-x86_64-unknown-linux-musl/lib
```

Note the lack of any entries under `lib/`.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.4, NixOS, 18.09.1420.5d4a1a3897e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1420.5d4a1a3897e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51923
