From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eduroam SSL incompatibilities
Date: Tue, 27 Aug 2019 01:26:47 +0000
Message-ID: <67540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67540
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
By running any nix command that would query the cache to download something it would fail due to a `SSL connect error`. Doing a bunch of restarting of the various networking services in different combinations eventually fixes the issue for a period of time.

**To Reproduce**
Not fully reproducible in any environment but consistent after bootup.
Steps to reproduce the behavior:
1. Configure `systemd-networkd` and `wpa_supplicant` for eduroam
2. Include CA certs (no difference)

**Expected behavior**
A clear and concise description of what you expected to happen.
Being able to download from the cache cleanly.

**Screenshots**
If applicable, add screenshots to help explain your problem.
```
warning: unable to download 'https://cache.nixos.org/v858vsjgx42qd8vvp2kkz1gzz1q57h60.narinfo': SSL connect error (35); retrying in 262 ms
warning: unable to download 'https://cache.nixos.org/v858vsjgx42qd8vvp2kkz1gzz1q57h60.narinfo': SSL connect error (35); retrying in 524 ms
warning: unable to download 'https://cache.nixos.org/v858vsjgx42qd8vvp2kkz1gzz1q57h60.narinfo': SSL connect error (35); retrying in 1048 ms
warning: unable to download 'https://cache.nixos.org/v858vsjgx42qd8vvp2kkz1gzz1q57h60.narinfo': SSL connect error (35); retrying in 2096 ms
error: unable to download 'https://cache.nixos.org/v858vsjgx42qd8vvp2kkz1gzz1q57h60.narinfo': SSL connect error (35)
```

**Additional context**
Add any other context about the problem here.
Diagnostic script output (https://gist.github.com/grahamc/df1bb806eb3552650d03eef7036a72ba)
https://gist.github.com/eadwu/eea0755ca1233617f32328bffbf96cb5

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
➜ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.10-hardened, NixOS, 19.09.git.63227b4 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6779_324a5dc9`
 - channels(root): `"nixos-19.09pre189585.1412af4b2cf"`
 - nixpkgs: `$HOME/Projects/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67540
