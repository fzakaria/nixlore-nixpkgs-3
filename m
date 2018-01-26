From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recursive nix?
Date: Fri, 26 Jan 2018 11:28:21 +0000
Message-ID: <34284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34284
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that this has been discussed many times before but I am not sure about the conclusion...

I want to build a JSON description of the nixpkgs collection with Nix. This would be a Nix derivation that runs `nix-env`. Is this possible?

Here is what I tried:

```
with import ./pkgs.nix {};

let nixpkgs = fetchTarball https://github.com/NixOS/nixpkgs/archive/66b4de79e3841530e6d9c6baf98702aa1f7124e4.tar.gz; in

runCommand "nixpkgs-json" { nativeBuildInputs = [ nix ]; }
  ''
    echo "running nix-env..."
    nix-env --show-trace -f ${./pkgs.nix} -qa --attr-path --drv-path --description --meta --json
  ''
```

and this produced the error:

```
running nix-env...
error: creating directory ‘/nix/var’: Permission denied
builder for ‘/nix/store/biy4h4igcswn81a188vv0q2b1ra9fw4x-nixpkgs-json.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34284
