From: "discordianfish" <discordianfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb fails to build on darwin
Date: Thu, 23 Jun 2016 10:04:17 +0000
Message-ID: <16450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16450
X-GitHub-Login: discordianfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In current master mongodb doesn't build on darwin (el capitain) because of:

```
Target 'build/nixos/mongo/mongo' depends on the availability of a system provided library for 'yaml', but no suitable library was found during configuration.
Target 'build/nixos/mongo/mongo' depends on the availability of a system provided library for 'yaml', but no suitable library was found during configuration.
```

I've tried to 3.2.7 with same results (after adding Security framework dependency).
Happy for any points.. Unfortunately I'm not very familiar with darwin nor scons. My bet is that scons is looking for yaml at the wrong place. Quick research showed LIBPATH as the path where scons is looking for libraries: http://scons.org/doc/1.1.0/HTML/scons-user/a4761.html#cv-LIBPATH
But adding `LIBPATH=\"${concatStringsSep ":" (map (input: "${input}/lib") buildInputs)}\"` to other-args didn't help either.
### Steps to reproduce

```
nix-build -A mongodb
```
## Technical details
- System: Darwin Admins-MacBook-Pro.local 15.5.0 Darwin Kernel Version 15.5.0: Tue Apr 19 18:36:36 PDT 2016; root:xnu-3248.50.21~8/RELEASE_X86_64 x86_64
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16450
