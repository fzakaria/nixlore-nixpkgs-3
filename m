From: "nkaretnikov" <nkaretnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-stable has an invalid sha256 hash
Date: Sun, 24 Apr 2016 21:42:46 +0000
Message-ID: <14961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14961
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While running `nixos-rebuild switch --upgrade`:

```
[...]
curl: (22) The requested URL returned error: 404 Not Found

trying http://mirror.pcbeta.com/google/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_49.0.2623.87-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying http://repo.fdzh.org/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_49.0.2623.87-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   185  100   185    0     0    261      0 --:--:-- --:--:-- --:--:--   262
100   161  100   161    0     0     76      0  0:00:02  0:00:02 --:--:--   133
100 5880k  100 5880k    0     0   887k      0  0:00:06  0:00:06 --:--:-- 1570k
output path ‘/nix/store/w21wkbwp951xjfs4bhc8lx0kszhrq6ks-google-chrome-stable_49.0.2623.87-1_amd64.deb’ should have sha256 hash ‘1k6nhccdqzzzicwi07nldqfsdlic65i2xfyb7dbasbbg9zl3s9yw’, instead has ‘1hhrxx0qgmircanmnpwsqpwl7y04qz98nj7h3bsk1ib5jrwx9w1m’
building path(s) ‘/nix/store/04kp3dg9qh38im6q8ygdkygsp02q42j8-chfn.pam’
```

Is this a malicious or broken mirror? Should it be removed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14961
