From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin 8.0 crashes when attempting to save a page/image (GLib-GIO-ERROR)
Date: Wed, 12 Sep 2018 23:22:45 +0000
Message-ID: <46587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46587
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc @joachifm
 
## Issue description

With the latest `tor-browser-bundle-bin`, attempting to save (e.g. by hitting `Ctrl+S`) a web page crashes the browser with the below error:

```
(firefox:29801): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
```

### Steps to reproduce

Build (`/nix/store/gjbwaq6ldnm8k3iilnycvfnpxilnli27-tor-browser-bundle-bin-8.0`) and run:

 ```shell
$ nix-build https://github.com/NixOS/nixpkgs/archive/master.tar.gz -A tor-browser-bundle-bin
$ ./result/bin/tor-browser
```

Hit `Ctrl+S`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46587
