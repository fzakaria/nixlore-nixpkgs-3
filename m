From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build fails; works when retried repeatedly
Date: Sun, 13 Nov 2016 22:25:32 +0000
Message-ID: <20394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20394
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My apologies in advance for a not well-researched issue, but the feedback cycle of multiple days makes it incredibly time-consuming to gather more details.

For testing https://github.com/NixOS/nixpkgs/issues/18538, I added
```
  nixpkgs.config.packageOverrides = pkgs: {
    libffi = pkgs.stdenv.lib.overrideDerivation pkgs.libffi (attrs: {
      outputs = attrs.outputs or ["out"] ++ ["debug"];
      buildInputs = attrs.buildInputs ++ [<nixpkgs/pkgs/build-support/setup-hooks/separate-debug-info.sh>];
    });
  };
```
to my `/etc/nixos/configuration.nix` and ran `nixos-rebuild switch`.

The build failed, I retried. It failed again, I retried, it eventually worked.

I set `nix.useSandbox = true`, so I’m not sure why builds are flaky. Are flaky builds a problem which is also observed/tracked elsewhere already?

Unfortunately, I don’t have much more detail than that, and I’m not sure in which logs you might be interested, so please let me know.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
17.03pre95306.a24728f (Gorilla)
```
* Nix version: (run `nix-env --version`)
```
nix-env (Nix) 1.11.4
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
"17.03pre95306.a24728f"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20394
