From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shotwell: Segmentation fault on current master
Date: Sat, 05 Oct 2019 04:49:55 +0000
Message-ID: <70435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70435
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
$ nix-shell --pure -p shotwell --run shotwell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz

(shotwell:15669): dbind-WARNING **: 04:47:47.933: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

(shotwell:15669): GLib-CRITICAL **: 04:47:48.013: g_strsplit: assertion 'string != NULL' failed
/tmp/nix-shell-15188-0/rc: line 1: 15669 Segmentation fault      (core dumped) shotwell
```

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03pre193829.f0fec244ca3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193829.f0fec244ca3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70435
