From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Tk is broken
Date: Mon, 05 Dec 2016 20:46:04 +0000
Message-ID: <20932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20932
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 16.09:

```
> nix-shell -p perlPackages.Tk
these derivations will be built:
  /nix/store/gn573fz1n286b4gmhb2y6w223i4xcnnr-Tk-804.032_501.tar.gz.drv
  /nix/store/6gkhjdhg31yqghdnwrmg25xd7a80lcxk-perl-Tk-804.032_501.drv
building path(s) ‘/nix/store/dwsfjxvqnz7qshdf53jxmig62l1nrk2i-Tk-804.032_501.tar.gz’

trying http://search.cpan.org/CPAN/authors/id/S/SR/SREZIC/Tk-804.032_501.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download Tk-804.032_501.tar.gz from any mirror
builder for ‘/nix/store/gn573fz1n286b4gmhb2y6w223i4xcnnr-Tk-804.032_501.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/6gkhjdhg31yqghdnwrmg25xd7a80lcxk-perl-Tk-804.032_501.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6gkhjdhg31yqghdnwrmg25xd7a80lcxk-perl-Tk-804.032_501.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20932
