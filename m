From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3: `libpython3.x.a` bloats the package
Date: Thu, 17 Dec 2026 09:31:43 +0000
Message-ID: <603604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603604
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217093143.DiMLKXewveyqVXTnAncNMVhoVz90F8aCgOgfQF_L-_A@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

`python3` installs the static library `lib/python3.x/config-3.x-<platform>/libpython3.x.a` into `out`. It is almost half of the store path:

| | NAR size | `libpython3.x.a` | `libpython3.x.so.1.0` |
|---|---|---|---|
| `python3-3.14.10` | 144.2 MB | 65 MB | 7.5 MB |

`bin/python3.x` links `libpython3.x.so`, and so do extension modules. But each closure with `python3` contains it. On NixOS it's always included, because `nixos-rebuild-ng` references `python3`.

### Steps to reproduce
```bash
nix build nixpkgs#python3
ls -lh result/lib/python3.14/config-3.14-x86_64-linux-gnu/libpython3.14.a lib/libpython3.14.so.1.0
```
### Expected behaviour

`libpython3.x.a` isn't needed in the package unless you're building a package that statically links python, so this is wasted transfer and disk space. It could go into a separate `dev` or `static` output instead for the packages that need it.

### Additional context

Kind of related is: https://github.com/NixOS/nixpkgs/issues/558527, if the archive wasn't included then the darwin closure wouldn't bloat either

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20261121.93a9ed0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/28gpircxj1kwq6cy2kvndn4c6085ah09-source`

### Notify maintainers

@mweinelt

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603604
