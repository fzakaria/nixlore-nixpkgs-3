From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fmod broken
Date: Wed, 14 Dec 2016 17:44:23 +0000
Message-ID: <21154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21154
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Fmod fails to build, because the download is [no longer available except by registering and explicitly requesting access from FMOD support](http://www.fmod.org/download/#Previous).
```
% nix-build '<nixpkgs>' -A fmod
these derivations will be built:
  /nix/store/qz6ilwx3d6882d9kcggirgwlxah8szd5-fmodapi44441linux.tar.gz.drv
  /nix/store/i57xrjj7j6cs42skyp320r26hwkpsjmy-fmod-4.44.41.drv
building path(s) ‘/nix/store/s4xq3cvn3p8z803wammqk6ilwyxq74pf-fmodapi44441linux.tar.gz’

trying http://www.fmod.org/download/fmodex/api/Linux/fmodapi44441linux.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3240  100  3240    0     0   6851      0 --:--:-- --:--:-- --:--:--  9446
output path ‘/nix/store/s4xq3cvn3p8z803wammqk6ilwyxq74pf-fmodapi44441linux.tar.gz’ has sha256 hash ‘0ll34c78f697f2sn8d1siah2jdla6ykqwa4pbpc9bkgpzy8izacz’ when ‘0qjvbhx9g6ijv542n6w3ryv20f74p1qx6bbllda9hl14683z8r8p’ was expected
cannot build derivation ‘/nix/store/i57xrjj7j6cs42skyp320r26hwkpsjmy-fmod-4.44.41.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/i57xrjj7j6cs42skyp320r26hwkpsjmy-fmod-4.44.41.drv’ failed
```
### Steps to reproduce
`nix-build '<nixpkgs>' -A fmod`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21154
