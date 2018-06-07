From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl fails to build (a URL seems to be down)
Date: Thu, 07 Jun 2018 21:11:19 +0000
Message-ID: <41646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41646
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Builds of `perl` are failing for me with:
```
...
trying https://anonscm.debian.org/viewvc/pkg-gnome/desktop/unstable/intltool/debian/patches/perl5.22-regex-fixes?revision=47258&view=co&pathrev=47258
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download perl-5.22.patch from any mirror
builder for '/nix/store/5nghdklzxxkmjvcyrss64karc9vr0jr6-perl-5.22.patch.drv' failed with exit code 1
...
```
Did `anonscm.debian.org` decide to stop hosting patches or something? There server itself is up.


## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"armv7l-linux"`
 - host os: `Linux 4.16.13, NixOS, 18.09.git.eb1d20b (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre140682.5da85431fb1"`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41646
