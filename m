From: "jesuspc" <jesuspc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terraform_0_10 package can not be built
Date: Thu, 02 Nov 2017 13:01:34 +0000
Message-ID: <31127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31127
X-GitHub-Login: jesuspc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The packages terraform_0_10 and terraform_0_10-full fail to build in nixos 17.09.

### Steps to reproduce

```bash
nix-env -iA nixos.terraform_0_10
```

It fails with

```
...
go build github.com/hashicorp/terraform/tools/terraform-bundle/e2etest: no buildable Go source files in /tmp/nix-build-terraform-0.10.7.drv-0/go/src/github.com/hashicorp/terraform/tools/terraform-bundle/e2etest
builder for ‘/nix/store/6z5n6cgc6gk8ar8rx3wx1xslywn5k761-terraform-0.10.7.drv’ failed with exit code 47
error: build of ‘/nix/store/6z5n6cgc6gk8ar8rx3wx1xslywn5k761-terraform-0.10.7.drv’ failed
```

## Technical details

* System: nixos 17.09
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1813.bf3dbc2b38
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31127
