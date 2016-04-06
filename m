From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TortoiseHG version included in nixpkgs is incompatible with the Mercurial version included
Date: Wed, 06 Apr 2016 00:43:28 +0000
Message-ID: <14481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14481
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed both Mercurial and TortoiseHG from nixpkgs in nixos-16.03, but starting up TortoiseHG just aborts with this error message:

```
#!python
** Mercurial version (3.7.1).  TortoiseHg version (3.6)
** Command: 
** CWD: /home/benme
** Encoding: UTF-8
** Extensions loaded: 
** Python version: 2.7.11 (default, Dec  5 2015, 19:47:20) [GCC 5.3.0]
** System: Linux benme-nixos 4.4.6 #1-NixOS SMP Wed Mar 16 15:43:17 UTC 2016 x86_64
** Qt-4.8.7 PyQt-4.11.3 QScintilla-2.9

This version of TortoiseHg requires Mercurial version 3.5.n to 3.6.n, but found 3.7.1
```

They're both installed by being listed in the `paths` of a `buildEnv` in my config.nix (`mercurialFull` and `tortoisehg`). I haven't done any overriding of either.
- System: NixOS: 16.03.503.3f96280 (Emu)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.503.3f96280

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14481
