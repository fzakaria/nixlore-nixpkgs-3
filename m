From: "iand675" <iand675@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use shared libsass for hsass
Date: Thu, 20 Aug 2015 02:54:04 +0000
Message-ID: <9360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9360
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this doesn't actually work at the moment– I'm trying to understand why. Even with this modification, using my nixpkgs fork with `nix-shell -v -I ~/nixpkgs --command "cabal configure"` on a package that depends on hsass doesn't seem to be using the flag like I'd like:
```
Configuring hlibsass-0.1.4.0...
Flags chosen: sharedlibsass=False, externallibsass=False
Dependency base >=4.7 && <5: using base-4.8.0.0
Dependency hlibsass -any: using hlibsass-0.1.4.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9360
base-commit: fb6502892ad5b19bd196f9faab9b942a3bfa5366
