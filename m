From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issues with sandboxing on macOS & Emacs
Date: Thu, 27 Sep 2018 02:24:31 +0000
Message-ID: <47413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47413
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have been looking at sandboxing & using it daily, but hit this issue. When running Emacs within a sandbox, I get:

```
dyld: Library not loaded: /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
  Referenced from: /nix/store/6ij4vgw7macqcbjss1py68xwmyghawh2-emacs-26.1/bin/emacs
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit: file system sandbox blocked stat()
        /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit: file system sandbox blocked stat()
```

Somehow the __impureHostDeps are not coming in for the frameworks to be usable. I am not familiar with how this is calculated but I think this is an issue that would effect anything using a framework.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47413
