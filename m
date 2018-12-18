From: "rydnr" <rydnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pharo: Support for Iceberg
Date: Tue, 18 Dec 2018 07:39:58 +0000
Message-ID: <52465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52465
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Pharo now includes a tool called Iceberg, capable of managing source code repositories from within the Pharo image. For git repositories, it relies upon `libgit2`.

For it to work in NixOS, we need to patch the Pharo elf to provide the path of `libgit2.so` dependency, and also add it to the same folder as the Pharo VM. This is needed because Iceberg assumes it'll be using the `libgit2` bundled by Pharo, which is expected to be in the same folder as the VM itself. Even if `libgit2` dependency is resolved at runtime, Iceberg performs that check and would fail if the file is not where Iceberg expects it to be.

### Steps to reproduce

- Install Pharo package.
- Launch Pharo (`curl get.pharo.org/61 | bash`; pharo Pharo.image`).
- Launch Iceberg inside Pharo.
- Check a `Module not found` error is thrown.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
error: undefined variable 'nix-info' at (string):1:94
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52465
