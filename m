From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x509-system has "secret" dependencies that are not represented
Date: Sat, 16 Aug 2014 21:14:21 +0000
Message-ID: <3629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3629
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent ages trying to figure out an obscure error in a package that depends very indirectly from it:

```
Left (HTTPConnectionError security: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory))
```

Turns out that x509-system calls out (somewhat unsurprisingly) to your local system utilities for certificate management, and those dependencies are not represented in the nix expression. On Mac OS, it calls out to the built-in "security" utility, for example: https://github.com/vincenthz/hs-certificate/blob/0c6befefb01a9a18ed2f038341ddc31cbe57a0f2/x509-system/System/X509/MacOS.hs#L19. On a linux system it's reaching out to a fixed filesystem path.

Flatting for @peti who I believe maintains the cabal2nix packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3629
