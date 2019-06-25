From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gildas: Gtk-WARNING **: cannot open display
Date: Tue, 25 Jun 2019 19:04:44 +0000
Message-ID: <63779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63779
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Darwin, `gildas-20190601_b` gives the following error at run time:
```
Gtk-WARNING **: 20:55:03.666: cannot open display
``` 
and then it hangs. The bug occurred for the first time around June, 19th. Older generations work fine. `gildas` version hasn't changed meanwhile, so I suspect a problem with one of it dependency (`gtk2-x11`?).

### Steps to reproduce

```
% nix-shell -p gildas --run astro
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(smaret): `"nixpkgs-19.03pre170546.0f43790d2ce"`
 - nixpkgs: `/nix/store/yhgaaym5g59wf4b0dh453n9yw4i1xwhw-master.tar.gz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63779
