From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell does not change current directory
Date: Mon, 19 Nov 2018 20:12:57 +0000
Message-ID: <50778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50778
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `nix-shell -A hello '<nixpkgs>'` I get bash shell with current directory set to home

### Steps to reproduce

1. Open new terminal
2. `nix-shell -A hello '<nixpkgs>'`

#### Expected
3. Shell opened in work directory of `hello` package

#### Got
3. Shell with current directory set to `$HOME`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-gentoo, Gentoo, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(razor): `"nixpkgs-18.09.1228.a4c4cbb613c, nixos-18.09-18.09.1023.06fb0253afa"`
 - nixpkgs: `/home/razor/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50778
