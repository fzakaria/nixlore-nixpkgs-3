From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Riemann executable doesn't work
Date: Tue, 10 Jan 2017 22:00:18 +0000
Message-ID: <21790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21790
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #20821 was closed prematurely; 7bcc6e9c45afd9a7f69caa2ad6e75fb0051eab41 added the riemann run script, but it seems to need a wrapper to provide `java`, among other things.

```
$ nix-shell -p riemann --run riemann --pure
/nix/store/2l3ickwgfp8521b5npkfq2468rd8f02z-riemann-0.2.9/bin/riemann: line 50: exec: java: not found
$ nix-shell -p riemann -p jre --run riemann --pure
Error: Could not find or load main class riemann.bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21790
