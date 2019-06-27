From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mscgen: add darwin to meta.platforms
Date: Thu, 27 Jun 2019 19:09:08 +0000
Message-ID: <63868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63868
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`mscgen` appears to work without issue on darwin, sort of...

I built this without `sandbox = true` and it works fine, but with sandboxing enabled, it fails because it doesn't have permission to write to `/tmp` in:

```c
        static char tmpTemplate[] = "/tmp/mscgenXXXXXX";
        int h;

        outType  = ADRAW_FMT_PNG;
        outImage = tmpTemplate;

        /* Create temporary file */
        h = mkstemp(tmpTemplate);
```

However, looking at the nearby `#ifdef`, this should be an issue on Linux too.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [-] NixOS
   - [x] macOS
   - [-] other Linux distributions
- [-] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63868
base-commit: e961d31d837dd708a4f28f3bad8f7aad6586c40b
