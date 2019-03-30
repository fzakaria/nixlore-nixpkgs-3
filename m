From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 11:39:15 +0000
Message-ID: <58147.c478237793@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478237793
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I have sandbox enabled, and change the reference to the link section with `install_name_tool`, I get:

```
+++ /nix/store/fn6gwllqy98qhmizikmkzdfmpq05nyqr-zulu1.8.0_121-8.20.0.5/bin/javac -version
++ JAVAC_VERSION='dyld: Library not loaded: /nix/store/hdsb3b20czzy8424yzhx3xkfyr11mmh7-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Cocoa
  Referenced from: /nix/store/fn6gwllqy98qhmizikmkzdfmpq05nyqr-zulu1.8.0_121-8.20.0.5/bin/javac
  Reason: no suitable image found.  Did find:
        /nix/store/hdsb3b20czzy8424yzhx3xkfyr11mmh7-apple-framework-Cocoa/Library/Frameworks/Cocoa.framework/Cocoa: file system sandbox blocked stat()
        /System/Library/Frameworks/Cocoa.framework/Cocoa: file system sandbox blocked stat()'
```

The reference to the system framework might come from some other dynamic library loaded in `javac`, but it looks like even the library from nixpkgs cannot be accessed in the sandbox.
