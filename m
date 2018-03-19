From: "benkolera" <benkolera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox Wrapper & Chromium have a very limited mime type list
Date: Mon, 19 Mar 2018 09:42:38 +0000
Message-ID: <37366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37366
X-GitHub-Login: benkolera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Both firefox-wrapper and chromium seem to rely on the OS to get a list of extensions to mime types. On firefox-wrapper and chromium on nixos-17.09, neither browser can guess the mime type of an xlsx file.

xdg knows about the extension, but clearly neither browser consults that. 
```
$ xdg-mime query filetype ~/Downloads/foo.xlsx
application/vnd.openxmlformats-officedocument.spreadsheetml.sheet
```

### Steps to reproduce
Here is a small jsfiddle that can be used to show that the file upload form element returns a type for a pdf file but not an xlsx.

https://jsfiddle.net/q89vbo4q/31/

Copying /etc/mime.types from an ubuntu system to /etc/mime.types on my nixos system works around this issue for firefox but not chromium. Any thoughts from the people who know packaging firefox and chromium intimately?

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3159.c665fcca9e7 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3159.c665fcca9e7"`
 - channels(bkolera): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37366
