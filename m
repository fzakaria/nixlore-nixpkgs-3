From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bup: 0.29.2 -> 0.29.3
Date: Sat, 29 Feb 2020 13:30:47 +0000
Message-ID: <81370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81370
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 219ddc54e498cb875b2dd7ac37036e5cb6bf8a3d)

###### Motivation for this change

bup-0.29.2 which is currently in release-19.09 can't be built from source due to source hash mismatch:
```
> nix-build -A bup '<nixpkgs>' --substituters ''
these derivations will be built:
  /nix/store/jf4gjiy8wrw6h55gprwjjf4ywp20s4ih-source.drv
  /nix/store/5j3zz2xmb9gcy6594bmnj85f87jmmjhx-bup-0.29.2.drv
building '/nix/store/jf4gjiy8wrw6h55gprwjjf4ywp20s4ih-source.drv'...
error checking the existence of http://tarballs.nixos.org/sha256/17lpbyhf43gcln5s43m2zzgichcx7jq6ragcawfklw6svg1vnj89:
curl: (28) Connection timed out after 15000 milliseconds

trying https://github.com/bup/bup/archive/0.29.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   115  100   115    0     0    218      0 --:--:-- --:--:-- --:--:--   217
100  380k    0  380k    0     0   176k      0 --:--:--  0:00:02 --:--:--  353k
unpacking source archive /build/0.29.2.tar.gz
hash mismatch in fixed-output derivation '/nix/store/78m4hkq1nca176ncjgjd3ylhcsgkj0pj-source':
  wanted: sha256:17lpbyhf43gcln5s43m2zzgichcx7jq6ragcawfklw6svg1vnj89
  got:    sha256:07bllb9gi6mrgs28v2jdlsz7aq3vhlv60g65n3k1sir0q3xi2q6v
cannot build derivation '/nix/store/5j3zz2xmb9gcy6594bmnj85f87jmmjhx-bup-0.29.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5j3zz2xmb9gcy6594bmnj85f87jmmjhx-bup-0.29.2.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81370
base-commit: 57f92a2384b3e98a0286d01881bcb14f2b7a0af6
