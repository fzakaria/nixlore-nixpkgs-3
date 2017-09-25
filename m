From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools.examples.nix: set NIX_PAGER=cat environment variable
Date: Mon, 25 Sep 2017 07:46:26 +0000
Message-ID: <29765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29765
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`nix-store` was using `more` that was imported from the `eject` package. This commit explicitly sets the `NIX_PAGER` environment variable.

###### Things done
Manually tested the nix docker image:
```
nix-build ./ -A dockerTools.examples.nix
docker load -i result
docker run -it nix nix-store -qR /nix/store/zv86mp9qr1kk2sxv174fxrmly82wakr0-xz-5.2.3-bin
warning: the group ‘nixbld’ specified in ‘build-users-group’ does not exist
/nix/store/zpg78y1mf0di6127q6r51kgx2q8cxsvv-glibc-2.25-49
/nix/store/j41pm590lflva7kkx643kycix8njjrld-xz-5.2.3
/nix/store/zv86mp9qr1kk2sxv174fxrmly82wakr0-xz-5.2.3-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29765
base-commit: 32e4e2c47ba464baa32b92c53eba6d5d169125c0
