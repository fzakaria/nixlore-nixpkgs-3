From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtdeclarative: qmlplugindump does not work in derivation
Date: Fri, 09 Mar 2018 12:27:30 +0000
Message-ID: <36635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36635
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `qmlplugindump` (from `qtdeclarative-dev`) is run in a derivation, it fails with the message:

```
This application failed to start because it could not find or load the Qt platform plugin "minimal"
in "".
```

Other tools also behaves in a similar way: `qml`, `qmleasing`, `qmlscene`, `qmltestrunner`.

For more details, please see https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-370914734, https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371127818 and https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371705449.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36635
