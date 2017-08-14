From: "lzhang10" <lzhang10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken patch URL in pkgs/tools/misc/fontforge/default.nix
Date: Mon, 14 Aug 2017 19:58:13 +0000
Message-ID: <28270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28270
X-GitHub-Login: lzhang10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
in https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/fontforge/default.nix
the patch url is broken:

### Steps to reproduce
```
$ curl http://pkgs.fedoraproject.org/cgit/fontforge.git/plain/fontforge-20140813-use-system-uthash.patch?id=8bdf933
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
<html><head>
<title>301 Moved Permanently</title>
</head><body>
<h1>Moved Permanently</h1>
<p>The document has moved <a href="http://pkgs.fedoraproject.org/fontforge.git/plain/fontforge-20140813-use-system-uthash.patch?id=8bdf933">here</a>.</p>
</body></html>
```
However, the new URL (http://pkgs.fedoraproject.org/fontforge.git/plain/fontforge-20140813-use-system-uthash.patch?id=8bdf933) also gave a 404 error.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28270
