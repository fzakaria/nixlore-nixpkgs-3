From: "gabysbrain" <gabysbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: viber -- wrong sha256
Date: Wed, 21 Aug 2019 10:46:15 +0000
Message-ID: <67185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67185
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When installing viber, the download step won't complete because the package has an incorrect sha256. My nixos version is 19.03.173335.5e5a51f7868 (Koi)

**To Reproduce**
Steps to reproduce the behavior:
Ensure that you can install non-free packages:
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

then:
`nix-env -iA nixos.viber`

**Expected behavior**

Viber should install

**Screenshots**

```
building '/nix/store/rpz3rsrgy1kmqn65ajws3msvx1s9lkhc-viber.deb.drv'...

trying https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 80.0M  100 80.0M    0     0  49.4M      0  0:00:01  0:00:01 --:--:-- 49.3M
hash mismatch in fixed-output derivation '/nix/store/d8fa5z2rl1sf5v29ixyz6vh26rfrgp7c-viber.deb':
  wanted: sha256:06mp2wvqx4y6rd5gs2mh442qcykjrrvwnkhlpx0lara331i2p0lj
  got:    sha256:0z7ykrhj3iq4y319c614yh2whkwwfaj54c9rs51nc64czjddkmx5
```

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67185
