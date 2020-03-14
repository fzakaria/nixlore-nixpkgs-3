From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rPackages.rhdf5: fix installation for v1.4.3
Date: Sat, 14 Mar 2020 19:43:55 +0000
Message-ID: <82608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82608
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#81975 #### Motivation for this change
Rhdf5lib doesn't install. Fails due to configuration failure

###### Things done
switch zlib to zlib.dev
updated patch which broke when the underlying configure file changed upstream
tested installation using nix-env
tested in rstudio. library rhd5 now loads

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82608
base-commit: 94a67e67b85b30ec385620e5f260331ea2162006
