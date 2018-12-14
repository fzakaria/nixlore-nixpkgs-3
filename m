From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: cannot initialize, tries to write to /nix/store
Date: Fri, 14 Dec 2018 16:09:19 +0000
Message-ID: <52073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`code --verbose`
```                                     
(code:12592): Gtk-WARNING **: 10:06:23.950: Theme parsing error: gtk.css:68:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(code:12592): Gtk-WARNING **: 10:06:23.950: Theme parsing error: gtk.css:69:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version
(code:12592): Gtk-WARNING **: 10:06:23.950: Theme parsing error: gtk.css:73:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version
[12623:1214/100624.214195:ERROR:sandbox_linux.cc(344)] InitializeSandbox() called with multiple threads in process gpu-process.
[main 10:06:24 AM] Startup error: Error: EROFS: read-only file system, mkdir '/nix/store/02h1wqnclzzww1b47p0wmxhipnlvlzip-vscode-extensions-1.29.1/share'
[main 10:06:24 AM] Lifecycle#kill()
```

### Steps to reproduce
Install vscode with extensions from nixpkgs, systemwide, try to run.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0, NixOS, 19.03pre162639.e0a4d1083f5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162639.e0a4d1083f5, nixpkgs-19.03pre155263.20c4986c4dd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52073
