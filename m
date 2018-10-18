From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-journal-flush.service is blocking systemd-user-sessions.service,slowing down startup
Date: Thu, 18 Oct 2018 07:08:01 +0000
Message-ID: <48654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48654
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

According to `systemd-analyze` `systemd-journal-flush` is adding 1 minute(!) to the startup time.
```
systemd-analyze critical-chain

graphical.target @1min 11.392s
└─multi-user.target @1min 11.392s
  └─getty.target @1min 11.392s
    └─getty@tty1.service @1min 11.392s
      └─systemd-user-sessions.service @1min 11.298s +92ms
        └─systemd-journal-flush.service @5.896s +1min 5.401s
          └─systemd-remount-fs.service @3.230s +2.663s
            └─systemd-journald.socket @3.227s
              └─-.mount @3.191s
                └─system.slice @3.191s
                  └─-.slice @3.191s

```
Can't we put it as a non-blocking service?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `"nixpkgs-19.03pre154487.0a7e258012b"`
 - channels(pasquale): `"nixpkgs-19.03pre153701.46651b82b87"`
 - nixpkgs: `/home/pasquale/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48654
